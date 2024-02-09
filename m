From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Fri, 09 Feb 2024 14:25:27 +0000
Message-ID: <286172.c1936028502@nixpkgs.nixlore.dev>
In-Reply-To: <286172@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#issuecomment-1936028502
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Two new options lead me into the shittiest rabbit holes in a long time. It's barely funny anymore.

That's the third escalating PR against Matrix from you that I'm reviewing, so perhaps it's my fault after all. In that case I'm sorry %) 

> So we now drop the registration script, if the clientListener has no bind addresses. 🤷

That's fine for me, I'm using OIDC anyways.
I'm happy to re-check the current state now.

However, I think it's a bit surprising if the script disappears when using UDS, so we should do e.g.
* warn about this in the manual: iirc the registration script is mentioned there anyways.
* perhaps even raise a warning? I.e. `enableRegistrationScript` is `true` by default. If the client listener uses UDS and the option is still true, a warning should be raised.

I'm fine with either option.
