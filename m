From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Correct password option docs and add related tests
Date: Mon, 25 Nov 2024 00:51:02 +0000
Message-ID: <310484.rc1855648998@nixpkgs.nixlore.dev>
In-Reply-To: <310484.rc1855173393@nixpkgs.nixlore.dev>
References: <310484@nixpkgs.nixlore.dev> <310484.rc1855173393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310484#discussion_r1855648998
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/password-option-override-ordering.nix b/nixos/tests/password-option-override-ordering.nix
> @@ -0,0 +1,151 @@
> [...]
> +
> +      with subtest("dan user has correct password"):
> +        print(machine.succeed("getent passwd dan"))
> +        assert "${hashed_bcrypt}" in machine.succeed("getent shadow dan"), "dan user password is not correct"
> +
> +      with subtest("greg user has correct password"):
> +        print(machine.succeed("getent passwd greg"))
> +        assert "${hashed_sha512crypt}" not in machine.succeed("getent shadow greg"), "greg user password is not correct"

> We could match the output of the hashed password from `getent` against the password set for greg here I think.

we can't do that when using plaintext password because the generated seed used for hashing the password when putting it in shadow isn't known in advance and will also change. Can only check exact match when providing the hash yourself.

> Also, it's a little weird that you return passwd rather than shadow above?

By return you mean what is printed ya? I switched them all to print `getent shadow`. Makes sense.
