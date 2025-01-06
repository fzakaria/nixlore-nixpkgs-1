From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {licenses, check-meta}: add support for faircode licenses and specific license acceptance
Date: Mon, 06 Jan 2025 19:37:16 +0000
Message-ID: <370685.rc1904559033@nixpkgs.nixlore.dev>
In-Reply-To: <370685.rc1903346029@nixpkgs.nixlore.dev>
References: <370685@nixpkgs.nixlore.dev> <370685.rc1903346029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370685#discussion_r1904559033
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -2,25 +2,41 @@
> [...]
> +      # Most of our licenses are Free, explicitly declare unfree additions as such!
> +      free ? true,
> +      deprecated ? false,
> +      spdxId ? null,
> +      url ? null,
> +      fullName ? null,
> +      redistributable ? free,
> +      faircode ? false,

Well, things like the right to fork aren’t really relevant to direct deployment on a NixOS system other than ideologically, and the use restrictions of the various fair‐code licences are quite different. The summary on the fair‐code site that fair‐code software “is commercially restricted by its authors” is not really an accurate description of the freedoms and obligations.

For instance, SSPL makes no discrimination against commercial vs. non‐commercial use, but imposes extremely onerous requirements if you provide the functionality of the program as a network service that are effectively designed to make it all but impossible to comply with. This means that both non‐commercial and commercial use of MongoDB can be incredibly fraught depending on exactly how you’re using it.

BSL, on the other hand, forbids all “production” use by default. For any production use, it depends on an Additional Use Grant which can vary per the individual software. For MariaDB, this permits use “with a total of less than three server instances in production”. Totally different situation to SSPL, where you can deploy it however you want on however many machines as long as you don’t offer the functionality of the software as a service (or provide source for the entire universe).

Commons Clause does directly prevent “Selling” the software, but even that is distinct from use of the software in a commercial context – it’s related to taking fees for “a product or service whose value derives, entirely or substantially, from the functionality of the Software”. (Does that include a service that wouldn’t be possible without the software but that doesn’t directly offer its functionality to users? Who knows! They claim not in the FAQ, but as they say, “The Commons Clause was intended, in practice, to have virtually no effect other than force a negotiation with those who take predatory commercial advantage of open source development”. Clarity isn’t really a goal.)

Finally, the Sustainable Use License, from the creators of the fair‐code website, does in fact restrict all commercial usage (outside of “internal business purposes”‚.

There is no real commonality to the legal permissions and requirements fair‐code licences give to you under other than *most* software under those licences is going to be okay to use on small, non‐commercial deployments that don’t provide direct access to the software’s functionality. The only thing they really have in common is that they were drafted by companies that were unhappy with AWS, and that they’re frequently designed to make it difficult to tell whether your use is covered unless you have really good lawyers, in order to encourage you to pay for a less restrictive licence. It’s just bad marketing, bundling together a bunch of very different licences that were all created in reaction to the same dynamic in order to promote one of the newer entries, n8n’s Sustainable Use License. It’s nothing like the basic FOSS freedoms, or even like the various different forms of copyleft.
