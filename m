From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagiosPlugins.check_interfaces: init at 1.4.4
Date: Mon, 28 Oct 2024 19:57:02 +0000
Message-ID: <349568.rc1819672928@nixpkgs.nixlore.dev>
In-Reply-To: <349568.rc1819651268@nixpkgs.nixlore.dev>
References: <349568@nixpkgs.nixlore.dev> <349568.rc1819651268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349568#discussion_r1819672928
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios-plugins/check_interfaces/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_interfaces/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  postInstall = ''
> +    # Remove unnecessary header files
> +    rm --recursive $out/include
> +  '';
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion {

I found a workaround, looks like using the full path to the check_interfaces binary is a resolution:

```nix
  command = "${check_interfaces}/bin/check_interfaces --version";
```

Looks like this is related to this check which produces a SEGFAULT when `argv[0]` does not contains `/` character: https://github.com/NETWAYS/check_interfaces/blob/v1.4.3/check_interfaces.c#L1295

Example if I run check_interfaces from the result/bin directory like this:

```
$ PATH=. check_interfaces --version
Segmentation fault (core dumped)
```
