From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant secretsFile changes wrt special characters
Date: Tue, 17 Sep 2024 21:22:54 +0000
Message-ID: <342140.c2356960220@nixpkgs.nixlore.dev>
In-Reply-To: <342140@nixpkgs.nixlore.dev>
References: <342140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342140#issuecomment-2356960220
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh god, you're right: `wpa_config_get_line` does all sort of stuff:
```
  /* Skip white space from the beginning of line. */
  /* Skip comment lines and empty lines */
  /* Remove # comments unless they are within a double quoted string. */
  /* Remove trailing white space. */
```
