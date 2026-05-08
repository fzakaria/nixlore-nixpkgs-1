From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation/feature: How to configure GNOME Remote Desktop
Date: Fri, 08 May 2026 19:59:29 +0000
Message-ID: <266774.c4409439879@nixpkgs.nixlore.dev>
In-Reply-To: <266774@nixpkgs.nixlore.dev>
References: <266774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266774#issuecomment-4409439879
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems you can use stdin just for the password and that works successfully. `grdctl rdp set-credentials my_username <<< "$RDP_PASS"` works! This seems good enough?

Since it accepts the secret via STDIN, you might want to try alternatively:
`grdctl rdp set-credentials my_username < $CREDENTIALS_DIRECTORY/your-secret-name`

…so there's no way for the value to show up in ps.
