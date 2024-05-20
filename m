From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stackql: init at 0.5.643
Date: Mon, 20 May 2024 20:15:56 +0000
Message-ID: <312426.rc1607232023@nixpkgs.nixlore.dev>
In-Reply-To: <312426.patch.af9c962bec23@nixpkgs.nixlore.dev>
References: <312426@nixpkgs.nixlore.dev> <312426.patch.af9c962bec23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312426#discussion_r1607232023
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stackql/package.nix b/pkgs/by-name/st/stackql/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-xcly4jtdUkx/s+YWYFBVeuI2kQBu2oqbLN9ZKkHppkA=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/stackql/stackql/internal/stackql/cmd.BuildMajorVersion=${buildMajorVersion}"

```suggestion
    "-X github.com/stackql/stackql/internal/stackql/cmd.BuildMajorVersion=${builtins.elemAt (lib.splitVersion version) 0}"
```
