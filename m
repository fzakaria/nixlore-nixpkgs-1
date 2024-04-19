From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] private-gpt: init at 0.5.0
Date: Fri, 19 Apr 2024 18:04:58 +0000
Message-ID: <299738.rc1572733154@nixpkgs.nixlore.dev>
In-Reply-To: <299738@nixpkgs.nixlore.dev>
References: <299738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299738#discussion_r1572733154
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/private-gpt/package.nix b/pkgs/by-name/pr/private-gpt/package.nix
> @@ -0,0 +1,13 @@
> [...]
> +
> +python3Packages.toPythonApplication (python3Packages.private-gpt.overrideAttrs (oldAttrs: {
> +  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ makeBinaryWrapper ];
> +
> +  postInstall = ''
> +    makeWrapper ${python3Packages.python.interpreter} $out/bin/private-gpt \
> +      --prefix PYTHONPATH : "$PYTHONPATH" \
> +      --add-flags "-m private_gpt"

Do you think upstream would accept a PR wrapping their `uvicorn.run(...)` in:

```
def main():
  ...

if __name__ == "__main__":
  main()
```

so that you could instead specify `...:main` in pyproject.toml's `scripts`?

It's preferable to avoid setting `PYTHONPATH` when possible
