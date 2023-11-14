From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avr-sim: init at 2.8
Date: Tue, 14 Nov 2023 11:27:49 +0000
Message-ID: <267240.c1810028926@nixpkgs.nixlore.dev>
In-Reply-To: <267240@nixpkgs.nixlore.dev>
References: <267240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267240#issuecomment-1810028926
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry if my questions is stupid, but what should I do in this case? Should I host a copy of the source code?

You don't have to do anything, I was just making a comment/observation.

But if you want to create a mirror for avr-sim, for long-lasting reproducibility, just do it and change

`fetchurl { url = "https://UPSTREAM/filename"; sha256 = ...; }`

to

`fetchurl { urls = [ "https://UPSTREAM/filename" "https://YOUR_MIRROR/filename" ]; sha256 = ...; }`

The first URL will be tried first, and if it fails, fetchurl continues to the next URL(s) in the list.
