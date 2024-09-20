From: "ahuston-0" <ahuston-0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant secretsFile changes wrt special characters
Date: Fri, 20 Sep 2024 03:49:45 +0000
Message-ID: <342140.c2362703395@nixpkgs.nixlore.dev>
In-Reply-To: <342140@nixpkgs.nixlore.dev>
References: <342140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342140#issuecomment-2362703395
X-GitHub-Login: ahuston-0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can confirm the behaviour is indeed inconsistent. The problem appears to be due to the reuse of the code that parses wpa_supplicant.conf for loading the passwords. I guess they just did not think it through, also the format of this file is also not documented anywhere.
> 
> I have a fix in https://github.com/NixOS/nixpkgs/pull/342792 if you want to test. I tried the most insane passphrase and it works fine.
> 

~~Alrighty I just tried it and initial results, it appears to be working? I'll try a few different networks but this is the one I was having issues with so I think I'm good. Lmk if you want me to say the same on the PR~~

EDIT: somehow it was still pointing to the old generation, I switched to the new one again with the PR and i'm having the issue again. additional context, password contains `#^$`. im guessing i'm hitting an issue since `#` is considered a comment character. is there an easy way to escape that for the purposes of the password?
