From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nlohmann_json_schema_validator: init at 2.3.0
Date: Sat, 23 Dec 2023 16:16:14 +0000
Message-ID: <275224.rc1435642640@nixpkgs.nixlore.dev>
In-Reply-To: <275224.rc1435165611@nixpkgs.nixlore.dev>
References: <275224@nixpkgs.nixlore.dev> <275224.rc1435165611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275224#discussion_r1435642640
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

> Unless there is a clear binary the package provides which is the one users expect to be run, i oppose setting mainProgram. In such cases one is expected to use lib.getExe' or nix shell PKG -c binary ....

I would have set it to `json-schema-validate` since that's the thing in the package name. But feel free to merge if you think otherwise, the package looks good to me except for this.
