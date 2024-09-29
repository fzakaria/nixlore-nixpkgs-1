From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib.formats.xml: init
Date: Sun, 29 Sep 2024 17:29:29 +0000
Message-ID: <342633.rc1780093659@nixpkgs.nixlore.dev>
In-Reply-To: <342633.rc1765563140@nixpkgs.nixlore.dev>
References: <342633@nixpkgs.nixlore.dev> <342633.rc1765563140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342633#discussion_r1780093659
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
> @@ -469,4 +469,29 @@ in runBuildTests {
> [...]
> +      <root class="example" id="123">
> +        <child1 name="child1Name">text node</child1>
> +        <child2>
> +          <grandchild>This is a grandchild text node.</grandchild>
> +        </child2>
> +      </root>
> +    '';
> +  };

Ok, makes sense.

Handling foreign input while programming with hardcoded prefixes is basically wrong; an XML document should behave exactly the same under prefix renaming, but a lot of software requires certain prefixes, which is - in principle - wrong.
However, we will have to cater to such applications, and users who are kinda ok with such requirements, so that's just that.

Treating any node as _URI + tag_ instead of _prefix + tag_ makes any XML processing more robust (for an option type, the processing means implementing a `merge` operation for the XML representation), so that may be worth considering, but it seems that we'd end up writing a small library for that purpose; a bit of a research project.

So for now I think we only need to point out in the docs that the type deals with the concrete syntax of the XML, and all responsibility is on the user when it comes to the correctness of any use of namespace features.
