From: "EmergentMind" <EmergentMind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Correct password option docs and add related tests
Date: Tue, 26 Nov 2024 17:55:04 +0000
Message-ID: <310484.rc1859011892@nixpkgs.nixlore.dev>
In-Reply-To: <310484.patch.cb9b3fd78877@nixpkgs.nixlore.dev>
References: <310484@nixpkgs.nixlore.dev> <310484.patch.cb9b3fd78877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310484#discussion_r1859011892
X-GitHub-Login: EmergentMind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -69,6 +69,10 @@ let
>      {option}`users.mutableUsers` is false, you cannot change
>      user passwords, they will always be set according to the password
>      options.
> +
> +    NOTE: one exception is if [](#opt-systemd.sysusers.enable) is true. In this case
> +    one of `initialPassword`, `initialHashedPassword`, or `hashedPasswordFile`
> +    must be set. The order of overriding is the order of three listed above.

In this case, if I understand correctly (due to overridden options being silently dropped), _only_ these three options will be used. Is this worth stating for clarity? (similar to comments on lines below)

Also, for more consistency with other language used consider revising the sentence on order of overriding to something like: " The options silently discard others in the order of precedence given above."   Note this also includes a grammatical correction of "by the order of" to "in the order of" so existing use of the former could be corrected in this file (e.g. line 972)
 
 This also applies to the note on line 967
