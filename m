From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koboldcpp: init at 1.66
Date: Sun, 26 May 2024 18:33:59 +0000
Message-ID: <314450.rc1615306940@nixpkgs.nixlore.dev>
In-Reply-To: <314450.patch.55291de14661@nixpkgs.nixlore.dev>
References: <314450@nixpkgs.nixlore.dev> <314450.patch.55291de14661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314450#discussion_r1615306940
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    cp *.so "$out/bin"
> +    cp *.embd "$out/bin"
> +
> +    if [ ${lib.boolToString koboldLiteSupport} == "false" ]; then
> +      echo "koboldLiteSupport disabled, removing appropriate filew."
> +      rm "$out/bin/kcpp_docs.embd"
> +      rm "$out/bin/klite.embd"
> +    fi

```suggestion
    ${optionalString (!koboldLiteSupport) ''
      rm "$out/bin/kcpp_docs.embd"
      rm "$out/bin/klite.embd"
    ''}
```
I think this is a better approach. Also, since the option is enabled by default, I don't think it's worth leaving a comment with `echo`
