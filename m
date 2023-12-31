From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsclient-commands: init at unstable-2023-09-22
Date: Sun, 31 Dec 2023 13:55:14 +0000
Message-ID: <276376.rc1438887491@nixpkgs.nixlore.dev>
In-Reply-To: <276376.patch.34d44e4c8fe4@nixpkgs.nixlore.dev>
References: <276376@nixpkgs.nixlore.dev> <276376.patch.34d44e4c8fe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276376#discussion_r1438887491
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emacsclient-commands/package.nix b/pkgs/by-name/em/emacsclient-commands/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = pname;
> +    rev = "8f5c8a877794ed51f8225036e36fd5ce272b17f3";
> +    hash = "sha256-OlcB5VqWYdl0wz1y8nmG6Xgdf5IPOUQ31UG1TDxQAis=";
> +  };
> +
> +  vendorHash = "sha256-8oREed2Igz5UvUTDdOFwW5wQQy3H8Xj8epxo6gqnZFA=";
> +
> +  buildInputs = with pkgs; [go gnumake];

```suggestion
  buildInputs = [ gnumake ];
```
just pull in gnumake directly, and I think go is not needed here, since the buildGoMoudle builder already does the compiling for us.
