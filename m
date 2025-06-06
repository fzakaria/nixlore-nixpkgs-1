From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] karakeep: module tweaks and added module test
Date: Fri, 06 Jun 2025 09:00:31 +0000
Message-ID: <412414.rc2131812786@nixpkgs.nixlore.dev>
In-Reply-To: <412414.rc2125097338@nixpkgs.nixlore.dev>
References: <412414@nixpkgs.nixlore.dev> <412414.rc2125097338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412414#discussion_r2131812786
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/karakeep.nix b/nixos/modules/services/web-apps/karakeep.nix
> @@ -81,143 +68,164 @@ in
> [...]
> -      serviceConfig = {
> -        User = "karakeep";
> -        Group = "karakeep";
> -        ExecStart = "${cfg.package}/lib/karakeep/start-workers";
> -        StateDirectory = "karakeep";
> -        EnvironmentFile = environmentFiles;
> -        PrivateTmp = "yes";
> +      services.karakeep.environmentFiles = [

I suggest we define this as a list since by default options with type list stack. Here's an example:

I added this:

```diff
diff --git a/nixos/tests/web-apps/karakeep.nix b/nixos/tests/web-apps/karakeep.nix
index 53f6bcfc7e08..9e0609d82388 100644
--- a/nixos/tests/web-apps/karakeep.nix
+++ b/nixos/tests/web-apps/karakeep.nix
@@ -15,6 +15,7 @@ in

         services.karakeep = {
           enable = true;
+          environmentFiles = let txt = pkgs.writeText "test.env" "TEST_RUN=1"; txtFile = txt; in [txtFile];
           extraEnvironment = {
             HOST = host;
             PORT = toString port;
@@ -33,5 +34,7 @@ in
     resp = json.loads(client.wait_until_succeeds("curl -sS -f http://${host}:${toString port}/api/health", timeout=300))

     assert resp["status"] == "ok"
+    envfile = ${host}.succeed("systemctl show -p EnvironmentFiles karakeep-web.service")
+    print(envfile)
   '';
 }
```
And here's the output:

```
karakeep_server: waiting for unit karakeep-web
karakeep_server: waiting for the VM to finish booting
karakeep_server: Guest shell says: b'Spawning backdoor root shell...\n'
karakeep_server: connected to guest root shell
karakeep_server: (connecting took 0.00 seconds)
karakeep_server: (finished: waiting for the VM to finish booting, in 0.00 seconds)
karakeep_server: (finished: waiting for unit karakeep-web, in 0.07 seconds)
client: waiting for unit default.target
client: waiting for the VM to finish booting
client: Guest shell says: b'Spawning backdoor root shell...\n'
client: connected to guest root shell
client: (connecting took 0.00 seconds)
client: (finished: waiting for the VM to finish booting, in 0.00 seconds)
client: (finished: waiting for unit default.target, in 0.08 seconds)
client: waiting for success: curl -sS -f http://karakeep_server:3001/api/health
client: (finished: waiting for success: curl -sS -f http://karakeep_server:3001/api/health, in 0.20 seconds)
karakeep_server: must succeed: systemctl show -p EnvironmentFiles karakeep-web.service
karakeep_server: (finished: must succeed: systemctl show -p EnvironmentFiles karakeep-web.service, in 0.04 seconds)
EnvironmentFiles=/nix/store/4wm0hl5jj8z3sml4k8gf3qr1i81xi6jc-test.env (ignore_errors=no)
EnvironmentFiles=/var/lib/karakeep/settings.env (ignore_errors=no)

(finished: run the VM test script, in 0.40 seconds)
```

Both files are kept.

I need to double check how environmentfiles override each over in systemd units, but I agree that /var/lib/karakeep/settings.env should be overriden, so I'll fix that with [mkOrder](https://nixos.org/manual/nixos/stable/#sec-option-definitions-ordering).
