From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yara-x: init at 0.3.0
Date: Tue, 21 May 2024 09:11:26 +0000
Message-ID: <313215.r2068013337@nixpkgs.nixlore.dev>
In-Reply-To: <313215@nixpkgs.nixlore.dev>
References: <313215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313215#pullrequestreview-2068013337
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/313215#issuecomment-2122112579)
- [ ] all depending packages build
- [x] tested on x86_64

```txt
rule eicar_string {
    strings:
        $eicar = "X5O!P%@AP[4\\PZX54(P^)7CC)7}$EICAR-STANDARD-ANTIVIRUS-TEST-FILE!$H+H*" fullword ascii

    condition:
        all of them
}
```

```bash
$ ./results/yara-x/bin/yr scan /home/test /home/test
eicar_string /home/test/eicar.txt
────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
 49645 file(s) scanned in 1.1s. 1 file(s) matched.

```

Looks good to me beside the nitpicking.
