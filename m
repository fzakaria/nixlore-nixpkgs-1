From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/postsrd: settings option, hardening, postfix integration
Date: Mon, 14 Jul 2025 17:36:15 +0000
Message-ID: <424954.r3017150822@nixpkgs.nixlore.dev>
In-Reply-To: <424954@nixpkgs.nixlore.dev>
References: <424954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424954#pullrequestreview-3017150822
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried deploying this to my personal mailserver. The `srs-domain` setting caused trouble for me (I left a comment inline), but otherwise things built and deployed just fine. Unfortunately, I don't seem to be able to send email. Here's what I see in syslog:

```
Jul 14 17:31:10 doli postfix/smtpd[227119]: warning: connect to /run/postsrsd/socket: Permission denied
Jul 14 17:31:10 doli postfix/smtpd[227119]: warning: table socketmap:unix:/run/postsrsd/socket:reverse lookup error: Permission denied
Jul 14 17:31:10 doli postfix/smtpd[227119]: warning: socketmap:unix:/run/postsrsd/socket:reverse lookup error for "[redacted]"
```
