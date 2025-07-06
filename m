From: "jerrygreen" <jerrygreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: no custom "port" option
Date: Sun, 06 Jul 2025 16:55:38 +0000
Message-ID: <422897.c3042207891@nixpkgs.nixlore.dev>
In-Reply-To: <422897@nixpkgs.nixlore.dev>
References: <422897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422897#issuecomment-3042207891
X-GitHub-Login: jerrygreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right now, the module is strongly dependent on having an nginx in front to expose assets etc., so I don't see a particular reason to be able to change the UNIX socket to a TCP port.
>
> I don't think there's anything that needs to be changed in the Nextcloud module.

Thanks for prompt answer. Ok I see – if it's highly dependent on nginx, yes, I agree… It's not a minor thing to do, requires actually a lot of work, let alone decision making.

I will assume my initial issue closed but as closing questions may I ask a bunch – is there any way to raise a question for big decision such as getting rid of nginx? Like a discussion for the whole community, maybe some voting even? Should such kind of discussion be moved to Nextcloud forum?

*In case we can discuss it here:*

I mean, if you look at most of the modern tech, they all provide http server without requiring nginx. Ruby / NodeJS / Deno / Go / Java, even Python – all can provide http server all by their own, no nginx required. This is convenient because all you need is to provide some `--port` option for a custom port. Which is often useful when you have multiple services running on a server (it doesn't have anything to do with security as somebody thinks). Isn't this feasible with phpfpm alone, to have a tcp/http port?

I think this setting isn't simple enough to be considered self-explanatory:

> services.nginx.virtualHosts.\<name\>.listen.*.port

I mean, don't feel attacked with many words, and again thanks a lot for sharing it, and thankfully we have at least some way to configure it, it's good, case closed 😅 But wouldn't you agree also that ideally it should be simpler:

> services.nextcloud.port

Now this one is self-explanatory, you don't need to even think about the structure of the thing, what name you need to input, – you gain capabilities through simplicity. At while with `virtualHosts.<name>` you gain capabilities through some _name_ which doesn't really describe what this name is for. If you look at how the option is described at search.nixos.org, it says:

> Port number to listen on. If unset and the listen address is not a socket then nginx defaults to 80.

In other words: no mention of what the name is. And why we need a name at all. Of course from nginx standpoint, it makes sense, as an abstract solution they often need such technicalities. But for Nextcloud, all this doesn't really make sense, not much (nextcloud is kinda a name by itself). Having multiple entry points is a reason for user to involve something like nginx, yes. But in most cases one entry point is enough, rate limiting is not needing, http port can be provided by simpler libraries, and the whole nginx solution is unneeded in such case, it feels.

We also have some obscure `*` described inside this option. And what is it – multiple entry points for each of the multiple entry points… I guess? It all feels like some over-complication for a person who just wants to set some media server for his raspberry pi:

- What is the name? And why?
- What form the asterisk data should there be?
- Where do I get it (a name, and a structure example... probably will need some googling)

There's no shame in googling, but if a thing can be simpler to a point it is self-explanatory, then a person needs no googling, while gaining the same capabilities.

My case complex enough to needing a custom port. But not complex enough to involve nginx or anything more than one entry point (although by itself nginx is a great piece of software, but I stand for it's only needed on the user's discretion, rather than being mandatory).

Although, yes, with all said above, I see how it is seemingly a minor enough of a thing for such a big decision as ditching nginx. But that's what discussions are for. Maybe there are already some developers who did actually think something of the same, maybe with different reasons. Questions to be raised further:

- Are there any special capabilities nginx is doing, other than providing http port? (Like some smart caching? Rate limiting? Anything at all?)
- Doesn't phpfpm provide the same or some the same capabilities?
– Or should some another library has to be added? (PHP probably has http servers right?)
- Even if there are reasons why nginx is there, are all those reasons actually valid for all cases to make this the default? (I mean, if you're running a home server, you probably don't need rate limiting)

I may not answer all these questions. But I can raise them for others to notice and evaluate, in a motivation to make Nextcloud hopefully simpler to use (and therefore be more widespread, and everybody wins from this, because more people will ditch Google in favor of Nextcloud).

Thanks.
