From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: strip signature files from NuGet
Date: Sun, 14 Jul 2024 14:57:08 +0000
Message-ID: <326785.rc1677151656@nixpkgs.nixlore.dev>
In-Reply-To: <326785.rc1677100522@nixpkgs.nixlore.dev>
References: <326785@nixpkgs.nixlore.dev> <326785.rc1677100522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326785#discussion_r1677151656
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -1,14 +1,34 @@
> [...]
> +      # Non-NuGet.org sources might not have a signature file.
> +      fixupPhase = ''
> +        runHook preFixup
> +        if zip --show-files "$out" | grep --quiet --line-regexp '[[:space:]]\+\.signature\.p7s'; then
> +          local tmp_file
> +          tmp_file=$(mktemp tmp-XXXXXXXX.zip)
> +          cp "$out" "$tmp_file"
> +          zip -d "$tmp_file" .signature.p7s

I guess we should assume that `zip -d` might want to write a temp file next to the target zip, which would be bad in the nix store.

[...] I actually just tested this with strace and it's doing 

```
rename("/nix/store/ziMkPS9K", "/nix/store/qk8kffricm52gj6agd0lii7j3g74i95f-Microsoft.TestPlatform.ObjectModel.17.8.0.nupkg") = 0
```

I'm not sure why that's allowed in the linux sandbox to be honest.

I like to avoid using `$TMPDIR` in derivations if at all possible, because it ends up polluting the user's directory when run in `nix-shell`.

I think what I'd suggest in this case is to copy the package into the build dir in `unpackPhase`, and then strip the signature in `patchPhase`?
