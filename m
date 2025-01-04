From: "peeley" <peeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: am2rlauncher: The game no longer launches
Date: Sat, 04 Jan 2025 00:31:06 +0000
Message-ID: <370680.c2569963534@nixpkgs.nixlore.dev>
In-Reply-To: <370680@nixpkgs.nixlore.dev>
References: <370680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370680#issuecomment-2569963534
X-GitHub-Login: peeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, even if the binary is patched to link against `libcrypto.so.1.1` and `libssl.so.1.1` like so:
```
patchelf runner \
    --replace-needed "libcrypto.so.1.0.0" "libcrypto.so.1.1" \
    --replace-needed "libssl.so.1.0.0" "libssl.so.1.1"
```

the binary still requires symbols versioned with `OPENSSL_1.0.0`, and fails with the following error message:
```
$ ./runner
/home/user/code/AM2R-Autopatcher-Linux/am2r_1.5.5/.runner-unwrapped: /lib32/libcrypto.so.1.1: version `OPENSSL_1.0.0' not found (required by /home/user/code/AM2R-Autopatcher-Linux/am2r_1.5.5/.runner-unwrapped)
/home/user/code/AM2R-Autopatcher-Linux/am2r_1.5.5/.runner-unwrapped: /lib32/libssl.so.1.1: version `OPENSSL_1.0.0' not found (required by /home/user/code/AM2R-Autopatcher-Linux/am2r_1.5.5/.runner-unwrapped)
```

last time I tried out that method was >1 year ago though, so I can also re-explore linking against OpenSSL 1.1 to see if there's anything I didn't try last time.
