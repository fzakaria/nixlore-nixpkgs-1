From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant secretsFile changes wrt special characters
Date: Tue, 17 Sep 2024 20:58:14 +0000
Message-ID: <342140.c2356923147@nixpkgs.nixlore.dev>
In-Reply-To: <342140@nixpkgs.nixlore.dev>
References: <342140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342140#issuecomment-2356923147
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using \ to escape the $s in the password was also not a fix; but did not trigger a length error, which means the \ are being handled as special characters; which makes me think that other symbols are too.

I'm pretty sure there are no characters being interpreted specially: if you look at the [implementation](https://w1.fi/cgit/hostap/tree/src/utils/ext_password_file.c#n100) it's literally splitting the line at `=` symbol and taking the second part, that's it. Unless, it's done somewhere else, but then I guess it should do the same when putting it directly in the configuration.
