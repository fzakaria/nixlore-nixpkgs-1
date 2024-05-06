From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/oauth2-proxy{,-nginx}:_renamed_from_oauth?= =?utf-8?q?2=5Fproxy,_also_renamed_the_servi=E2=80=A6?=
Date: Mon, 06 May 2024 18:41:07 +0000
Message-ID: <273233.c2096676461@nixpkgs.nixlore.dev>
In-Reply-To: <273233@nixpkgs.nixlore.dev>
References: <273233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273233#issuecomment-2096676461
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Missed one import from `lib`, I think:

```
       error: undefined variable 'optionalAttrs'
       at /nix/store/3pif36ks3f56py4wb1dkq6sh0nkf3ygj-source/nixos/modules/services/security/oauth2-proxy.nix:20:47:
           19|
           20|     google = cfg: { google = with cfg.google; optionalAttrs (groups != []) {
             |                                               ^
           21|       admin-email = adminEmail;
```
