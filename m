From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] private-gpt: init at 0.5.0
Date: Wed, 24 Apr 2024 13:07:27 +0000
Message-ID: <305586.rc1577854214@nixpkgs.nixlore.dev>
In-Reply-To: <305586.patch.0a3301fd910c@nixpkgs.nixlore.dev>
References: <305586@nixpkgs.nixlore.dev> <305586.patch.0a3301fd910c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305586#discussion_r1577854214
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/private-gpt/default.nix b/pkgs/development/python-modules/private-gpt/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +  # This is need for running the tests and the service in offline mode,
> +  # See related issue at https://github.com/zylon-ai/private-gpt/issues/1870
> +  passthru.cl100k_base.tiktoken = fetchurl {
> +    url = "https://openaipublic.blob.core.windows.net/encodings/cl100k_base.tiktoken";
> +    hash = "sha256-Ijkht27pm96ZW3/3OFE+7xAPtR0YyTWXoRO8/+hlsqc=";
> +  };
> +
> +  passthru.optional-dependencies = with python3.pkgs; {

```suggestion
  passthru.optional-dependencies = with python.pkgs; {
```
