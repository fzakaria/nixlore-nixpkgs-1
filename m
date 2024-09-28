From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: attrsWith named placeholder
Date: Sat, 28 Sep 2024 08:32:33 +0000
Message-ID: <344216.rc1779444367@nixpkgs.nixlore.dev>
In-Reply-To: <344216.patch.d504a1e68085@nixpkgs.nixlore.dev>
References: <344216@nixpkgs.nixlore.dev> <344216.patch.d504a1e68085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344216#discussion_r1779444367
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -1851,6 +1851,44 @@ runTests {
> [...]
> +
> +  testShowOptionWithPlaceholder = {
> +    # <name>, *, should now be escaped. It is used as a placeholder by convention.
> +    # Other symbols should be escaped. `{}`
> +    expr = lib.showOption ["<name>" "<myName>" "*" "{foo}"];
> +    expected = "<name>.<myName>.*.\"{foo}\"";
> +  };
> +

Thanks for writing tests :heart: 

I'd swear I've tested using `optionAttrSetToDocList` before, but that must have been on an unmerged PR or external project. Anyway, it'd be good to also test this in a more end-to-end way. You can keep the tests you already wrote.
