From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox NixExtensions no longer works after upgrading to 23.11
Date: Fri, 03 Jan 2025 19:20:19 +0000
Message-ID: <273509.c2569704549@nixpkgs.nixlore.dev>
In-Reply-To: <273509@nixpkgs.nixlore.dev>
References: <273509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273509#issuecomment-2569704549
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@walseb Ah, I see, yes I am still getting that error. I am however looking to declaratively set the extensions using `nixExtensions`:

https://github.com/jshcmpbll/jsh-nix/blob/f33fb48a4ebec7e333a561495babad357f147b46/dots/pkgs.nix#L10-L26
```
      nixExtensions = [
        (pkgs.fetchFirefoxAddon {
          name = "1password";
          url = "https://addons.mozilla.org/firefox/downloads/file/4404461/1password_x_password_manager-8.10.56.28.xpi";
          sha256 = "sha256-3SPjR6e1G4pu8uu0Y3ZKsI3sCQDf50VLWIyhI6dEnXE=";
        })
        (pkgs.fetchFirefoxAddon {
          name = "ublock";
          url = "https://addons.mozilla.org/firefox/downloads/file/4391011/ublock_origin-1.61.2.xpi";
          sha256 = "sha256-7jpySkb/MsF9FyMHf+zG7ef9q3QhVAILUftiU93LuhQ=";
        })
        (pkgs.fetchFirefoxAddon {
          name = "custom_user_agent_revived";
          url = "https://addons.mozilla.org/firefox/downloads/file/3648268/custom_user_agent_revived-0.2.1.xpi";
          sha256 = "sha256-yOrXRXT8qjz4AI1Rw6r+ISogMRk0/OpMo0rEVJwT+J4=";
        })
      ];
```
