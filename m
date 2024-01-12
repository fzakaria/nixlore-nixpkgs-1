From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gjs: 1.78.1 -> 1.78.3
Date: Fri, 12 Jan 2024 20:34:00 +0000
Message-ID: <279871.c1889914801@nixpkgs.nixlore.dev>
In-Reply-To: <279871@nixpkgs.nixlore.dev>
References: <279871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279871#issuecomment-1889914801
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, looks like `Xorg` fails to start for `DRI` initialization problems:

```
vm-test-run-gjs> machine # #9  0x00007f9843d6a884 u_pipe_screen_get_param_defaults (kms_swrast_dri.so + 0xc80884)
vm-test-run-gjs> machine # #10 0x00007f984319eb50 dri2_init_screen_extensions (kms_swrast_dri.so + 0xb4b50)
vm-test-run-gjs> machine # #11 0x00007f984319ef70 dri_swrast_kms_init_screen (kms_swrast_dri.so + 0xb4f70)
```
