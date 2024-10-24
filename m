From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeditor: init at 1.4.1
Date: Thu, 24 Oct 2024 16:22:39 +0000
Message-ID: <349470.rc1815341105@nixpkgs.nixlore.dev>
In-Reply-To: <349470.rc1814626775@nixpkgs.nixlore.dev>
References: <349470@nixpkgs.nixlore.dev> <349470.rc1814626775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349470#discussion_r1815341105
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apkeditor/package.nix b/pkgs/by-name/ap/apkeditor/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +in
> +buildEnv {
> +  name = "${pname}-${version}";
> +
> +  paths = [
> +    (writeShellScriptBin "APKEditor" ''
> +      exec ${lib.getExe jre} -jar ${jar} "$@"
> +    '')

This is a CLI app.
