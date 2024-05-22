From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber-lang: init at 0.3.1-alpha
Date: Wed, 22 May 2024 21:05:21 +0000
Message-ID: <313774.rc1610649068@nixpkgs.nixlore.dev>
In-Reply-To: <313774.rc1610637068@nixpkgs.nixlore.dev>
References: <313774@nixpkgs.nixlore.dev> <313774.rc1610637068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313774#discussion_r1610649068
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amber-lang/bash-path.patch b/pkgs/by-name/am/amber-lang/bash-path.patch
> @@ -0,0 +1,146 @@
> [...]
> ++            .wait()
> ++            .unwrap();
> +     }
> +
> +     #[allow(dead_code)]
> +     pub fn test_eval(&mut self) -> Result<String, Message> {
> +         self.compile().map_or_else(Err, |(_, code)| {
> +             let child = Command::new("/bin/bash")

It would make sense to change to me since `test_eval()` is what's being used for the tests -> https://github.com/Ph0enixKM/Amber/blob/4d4db1e384343d49e347e95fdd73e007f4c12fef/src/tests/validity.rs#L6
