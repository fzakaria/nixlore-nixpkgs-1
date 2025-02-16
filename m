From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/reposilite: init module
Date: Sun, 16 Feb 2025 22:25:59 +0000
Message-ID: <381197.rc1957429197@nixpkgs.nixlore.dev>
In-Reply-To: <381197.patch.dfaad22261b3@nixpkgs.nixlore.dev>
References: <381197@nixpkgs.nixlore.dev> <381197.patch.dfaad22261b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381197#discussion_r1957429197
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/reposilite.nix b/nixos/modules/services/web-apps/reposilite.nix
> @@ -0,0 +1,439 @@
> [...]
> +      serviceConfig = lib.mkMerge [
> +        (lib.mkIf (builtins.dirOf cfg.workingDirectory == "/var/lib") {
> +          StateDirectory = builtins.baseNameOf cfg.workingDirectory;
> +          StateDirectoryMode = "700";
> +        })
> +        {
> +          Type = "exec";
> +          Restart = "always";

```suggestion
          Restart = "on-failure";
```
