From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Guidelines / Recommendations for when to configure nginx in a service module?
Date: Sun, 03 Aug 2025 13:27:01 +0000
Message-ID: <277723.c3148424556@nixpkgs.nixlore.dev>
In-Reply-To: <277723@nixpkgs.nixlore.dev>
References: <277723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277723#issuecomment-3148424556
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for not getting back on this.

Fwiw another idea I had after talking about this with @RaitoBezarius a few weeks ago is to implement modules in a way that the nginx-part can be deployed to a different host. That'd make the modules useful for more people in quite a bunch of cases.

---

> I don't think we gain much by that move other than that it might be forgotten to be updated.

Isn't this something that can be enforced with tests and reviewers? Strictly speaking the risk of forgetting to update things already exists, with module/package pairs being the most obvious example.

> I think most problems we have boil down to nginx not being of a freeform type and having way to many specific settings for specific things that in the end just concats strings.

The concrete problem is something different though: whenever I add a module where somebody added nginx-support, I have to check how exactly things are put together. Is there a weird default for the hostname? Do I need to enable/disable TLS? Are there some more assumptions I'm breaking by turning off nginx?

That being said, nginx is a pretty weird mix of declarative and imperative: e.g. the exact position of a `return` matters. Also, I'm not sure if there's a non-cursed way to write `if`-blocks with that. But that might be my bias of having touched too many grown, non-trivial nginx configurations.

>  Also I don't want to support more remote types of deployment because we don't have full control over that in code.

I think it's perfectly valid to make the constraint that both sides (i.e. reverse proxy and application) require the same nixpkgs with any other setup being unsupported and rejected with wontfix. Because I agree, otherwise we'll have no chance of progressing in any way.
