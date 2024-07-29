From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seclists: add archiveExtract option
Date: Mon, 29 Jul 2024 16:16:10 +0000
Message-ID: <329917.c2256359263@nixpkgs.nixlore.dev>
In-Reply-To: <329917@nixpkgs.nixlore.dev>
References: <329917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329917#issuecomment-2256359263
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for working on this, sorry I couldn't review sooner.

I see two issues with the current implementation:
1. It doesn't allow to extract other lists than `rockyou`, while there are many others:
```shell
$ find /nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/ -name '*.tar.gz'
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Payloads/Zip-Bombs/r.tar.gz
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Passwords/Leaked-Databases/rockyou.txt.tar.gz
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Passwords/Leaked-Databases/rockyou-withcount.txt.tar.gz

$ find /nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/ -name '*.zip'
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Payloads/File-Names/directory-traversal.zip
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Payloads/File-Names/max-length.zip
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Payloads/Zip-Traversal/depth-02.zip
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Payloads/Zip-Traversal/depth-07.zip
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Payloads/Zip-Traversal/depth-09.zip
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Payloads/Zip-Traversal/depth-01.zip
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Payloads/Zip-Traversal/depth-06.zip
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Payloads/Zip-Traversal/depth-08.zip
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Payloads/Zip-Traversal/depth-04.zip
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Payloads/Zip-Traversal/depth-03.zip
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Payloads/Zip-Traversal/depth-05.zip
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Payloads/Zip-Traversal/depth-00.zip
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Payloads/Zip-Traversal/depth-10.zip
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Payloads/Zip-Bombs/338.zip
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Payloads/Zip-Bombs/42-passwordless.zip
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Payloads/Zip-Bombs/42-password-42.zip
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Payloads/Zip-Bombs/zip-bomb.zip
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Payloads/Zip-Bombs/zblg.zip
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Payloads/Zip-Bombs/r.zip
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Payloads/Zip-Bombs/zbsm.zip
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Payloads/Zip-Bombs/zbxl.zip
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Payloads/Zip-Bombs/droste.zip
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Payloads/PHPInfo.zip
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Miscellaneous/top-domains-majestic.csv.zip
/nix/store/3cqccb7f94mzzz9nrkdwd2z1g90bclar-wordlists-collection/share/wordlists/seclists/Miscellaneous/top-domains-alexa.csv.zip
```

2. If it allowed to extract other files, the fact that it is a boolean gives you "all or nothing", which might explode the size of the package when installed.


A potential solution could be to pass a list of relative archives path to extract, which would be empty by default.
It would add extraction steps to the install script for each given path.
