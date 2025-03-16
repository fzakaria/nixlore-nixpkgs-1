From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] necesse-server: init at 0.31.1-17664948
Date: Sun, 16 Mar 2025 22:21:04 +0000
Message-ID: <390428.rc1997748809@nixpkgs.nixlore.dev>
In-Reply-To: <390428.patch.3b9649b2adf7@nixpkgs.nixlore.dev>
References: <390428@nixpkgs.nixlore.dev> <390428.patch.3b9649b2adf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390428#discussion_r1997748809
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/necesse-server/package.nix b/pkgs/by-name/ne/necesse-server/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    exec $jre/bin/java -jar $out/Server.jar $params
> +    EOF
> +    chmod +x $out/bin/necesse-server
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

remove with lib; as it increases eval times
