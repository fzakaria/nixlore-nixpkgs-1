From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nlohmann_json_schema_validator: init at 2.3.0
Date: Fri, 22 Dec 2023 15:33:37 +0000
Message-ID: <275224.rc1435165611@nixpkgs.nixlore.dev>
In-Reply-To: <275224.patch.f6b24b3b68df@nixpkgs.nixlore.dev>
References: <275224@nixpkgs.nixlore.dev> <275224.patch.f6b24b3b68df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275224#discussion_r1435165611
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix b/pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = {
> +    description = "JSON schema validator for JSON for Modern C++";
> +    homepage = "https://github.com/pboettch/json-schema-validator";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ br337 ];
> +    platforms = lib.platforms.all;
> +  };

please add `meta.mainProgram`, since the package adds multiple binarys and things like `lib.getExe` or `nix run` won't work without it.
