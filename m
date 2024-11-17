From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchsvn: unable to verify valid SSL certificate
Date: Sun, 17 Nov 2024 20:17:31 +0000
Message-ID: <356541.c2481536762@nixpkgs.nixlore.dev>
In-Reply-To: <356541@nixpkgs.nixlore.dev>
References: <356541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356541#issuecomment-2481536762
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve discovered that this can be worked around by patching [`fetchsvn`](https://github.com/NixOS/nixpkgs/blob/39e98fadd66c2564ac85b1f65bab89e044302c62/pkgs/build-support/fetchsvn/builder.sh#L22):
```diff
-svn export --trust-server-cert --non-interactive \
+svn export --trust-server-cert-failures=unknown-ca,expired --non-interactive \
```
Reference
```
  --trust-server-cert      : deprecated; same as
                             --trust-server-cert-failures=unknown-ca
  --trust-server-cert-failures ARG : with --non-interactive, accept SSL server
                             certificates with failures; ARG is comma-separated
                             list of 'unknown-ca' (Unknown Authority),
                             'cn-mismatch' (Hostname mismatch), 'expired'
                             (Expired certificate), 'not-yet-valid' (Not yet
                             valid certificate) and 'other' (all other not
                             separately classified certificate errors).
```
