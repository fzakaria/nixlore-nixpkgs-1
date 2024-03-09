From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kana: init at 1.4
Date: Sat, 09 Mar 2024 15:19:40 +0000
Message-ID: <292120.rc1518588360@nixpkgs.nixlore.dev>
In-Reply-To: <292120.rc1506374174@nixpkgs.nixlore.dev>
References: <292120@nixpkgs.nixlore.dev> <292120.rc1506374174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292120#discussion_r1518588360
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kana/package.nix b/pkgs/by-name/ka/kana/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ] ++ (with gst_all_1; [
> +    gstreamer
> +    gst-plugins-base
> +    gst-plugins-bad
> +    gst-plugins-good
> +  ]);
> +
> +  meta = with lib; {

> No, my request was consistent actually: I'm requesting a formal discussion about whether a particular format or feature should be adopted, and a documentation change indicating the best practice to follow (I know there is one waiting to be merged now).

Since nix.dev is NixOS-blessed documentation, their best pratices advices are authoritative, even if not vinculative.
Given the above,
- _finalAttrs_ gets rid of rec, and getting rid of rec is one of best practices
  - indeed finalAttrs is documented in the NixOS stdenv docs, have you read about it? 
- _no nested with_ aligns with avoiding `with`

>  I have long found that following some suggestions of newer modifications can be a problem: for example, when adding environment variables, although some committers think that we should always prefer env.XXX, there are also commiters suggesting me to remove the leading env.  

Currently, attributes not recognized by (say) stdenv.mkDerivation are treated as environment vars to the shell.

It can bring problematic issues, like "oh, i wrote propBuildInputs instead of propagatedBuildInputs, and this bug goes undetected".

By using env you are explicitly saying this is an environment variable.

Indeed this is one of examples given by dream2nix project to use NixOS-like modules:

https://nix-community.github.io/dream2nix/modules.html
