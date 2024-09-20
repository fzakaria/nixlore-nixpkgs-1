From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant secretsFile changes wrt special characters
Date: Fri, 20 Sep 2024 07:29:47 +0000
Message-ID: <342140.c2363019948@nixpkgs.nixlore.dev>
In-Reply-To: <342140@nixpkgs.nixlore.dev>
References: <342140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342140#issuecomment-2363019948
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> im guessing i'm hitting an issue since # is considered a comment character. is there an easy way to escape that for the purposes of the password?

Are you sure you're testing with the patch applied? With it `#` starts a comment only if it's the first character on a line.

I have updated the test to use this passphrase:
```
!,./;'[]\-=<>?:"{}|_+@$%^&*()`~ # ceci n'est pas un commentaire
```
as bad as it can get, and it's working fine.
