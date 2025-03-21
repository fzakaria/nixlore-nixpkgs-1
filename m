From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webex 45.2.0.31846 fails to open SAML login window
Date: Fri, 21 Mar 2025 10:34:05 +0000
Message-ID: <391804.c2742966089@nixpkgs.nixlore.dev>
In-Reply-To: <391804@nixpkgs.nixlore.dev>
References: <391804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391804#issuecomment-2742966089
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this issue is unique to the packaged version here (correct me if I'm wrong).

A workaround for this for now is to launch webex with the following env variables set: `QT_QPA_PLATFORM=xcb QT_XCB_GL_INTEGRATION=none webex`.

This forces webex to run in X11 mode which successfully displays log in page. After initial log in is completed, those variables are not needed anymore.
