From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang_27: init 27.0; erlang_27-rc3: remove
Date: Mon, 24 Jun 2024 13:30:35 +0000
Message-ID: <313173.c2186590869@nixpkgs.nixlore.dev>
In-Reply-To: <313173@nixpkgs.nixlore.dev>
References: <313173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313173#issuecomment-2186590869
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we don't want to do that, I'd advocate for disabling doc generation by default or for the smaller beam package sets.

Seems fine to me. We can easily add an attribute to override at minimum.

As for ex_doc, the current nix package comes with the run time. This makes sense. If we just used the binary people would also have to pull in a run time to use it. However, I am not opposed to only bringing in the executable in the generic erlang builder because we are building the run time before needing ex_doc. However, then you are maintaining two ex_docs. Just my two cents.

https://github.com/NixOS/nixpkgs/pull/321367 <- this one gives us the new ex_doc for OTP 27.1 when it releases. Just let me know what you want to do with it.
