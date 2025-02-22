From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Sat, 22 Feb 2025 14:35:51 +0000
Message-ID: <383282.rc1966525368@nixpkgs.nixlore.dev>
In-Reply-To: <383282.rc1966519227@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev> <383282.rc1966519227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#discussion_r1966525368
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
> @@ -201,14 +328,32 @@ in
> [...]
>  
>        serviceConfig = {
> -        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +        ExecStart = ''${h2oExe} ${
> +          lib.escapeShellArgs (
> +            lib.optionals (cfg.mode != null) [
> +              "--mode"
> +              cfg.mode

I don’t really know how any of these would behave as it wasn’t clear. IIRC, worker was used a lot in the docs (& also their default). Test would probably not be useful in the module even if it is a valid option. The default for this NixOS module is master since it is probably what folks wants, but you could even choose to set it to null to whatever the default behavior is (worker I think). I can’t say I know a whole lot about systemd to feel confident making these relevancy calls—just trying to expose the options to users if they know better than I do.
