From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't copy nginx/httpd vhost options to service modules using nginx
Date: Mon, 27 May 2024 11:00:50 +0000
Message-ID: <313412.c2133230352@nixpkgs.nixlore.dev>
In-Reply-To: <313412@nixpkgs.nixlore.dev>
References: <313412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313412#issuecomment-2133230352
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PS: out of curiosity @Ma27, any reason for pinging me, or did you just pick a random maintainer?

I picked most of the people I could trace back with `git blame` who seemed to originally add this. I wanted to make sure that I'm not missing reasons to leave it that way.

> However, we would need strict rules to get a clear documentation. Otherwise, we could end up with users writing a hardcoded virtualHosts:

Isn't the key for a virtualHost usually the domain it's served under?
My suggestion is to instruct people to do something like `services.nginx.virtualHosts.${config.services.nextcloud.hostName} = { ... };`. That way you won't need to worry about that.

> Be it with nginx, redis, postgres... Each module can enable them and wrap their options or not.

Sure, modules can touch other modules and to a certain degree it's a good thing. For instance, for PHP applications you _need_ some kind of reverse proxy that serves assets and forwards the correct prefixes to FPM, so it makes sense to configure it[1]. It usually makes sense to wrap this behind some kind of `services.foo.postgresql.enable` option to allow people to build environments where reverse-proxy/database/whatever lives on a different node.

That's not my point though: _some_ kind of wrapping tailored to the service is OK. It's not OK though to expose every single option of a different service module (as discussed above). Sooner or later you'll need to touch these modules directly.

> The nextcloud module configures nginx and redis. To modify default settings, use services.nginx.virtualHosts.${config.services.nextcloud.hostName} and services.redis.servers.${config.services.nextcloud.hostName}.

I think we'll need way more metadata fo rthi sto work. Because at the end of the day, `nginx` & `redis` touch other modules (i.e. `systemd.services`), so it needs to be defined what's actually interesting.
For now, I think it's OK to expose e.g. a `hostName` option and document in its description how the reverse-proxy can be modified.

> Option types are not guaranteed to be idempotent when their computed option values are reinterpreted as definitions (and then resolved and merged for the final nginx config). In fact it's easy to find an example where it goes wrong: all properties are lost, such as mkForce, mkBefore, etc

Good point! I think I've seen an issue related to that already, but forgot to mention it originally. Thanks for adding this!

> This solves the semantic issue, and gets rid of the duplicated option docs.

I'd argue that this approach is not desirable either:
* Tools like `nil` get very far with providing completion, however deferredModule won't work here since there are "de-facto" no options defined below a deferredModule.
* We'd still have combinations that don't make much sense (`globalRedirect` comes to mind) and I don't think that this should be exposed by a service module then. By using `services.nginx` for advanced configuration, it's clearer IMHO that you're now touching the reverse-proxy and not the application, so you need to make sure on your own that you do the right thing.

> It does make sense to have little convenience options for common modifications, although that could become a bit too arbitrary and bloated too

Agreed. Some basics (in the case discussed here e.g. `enable`, `hostName` & max "upload" size may make sense) are good to have. For everything else I'd argue it's better to "forward" users to the relevant modules (i.e. nginx in this case).

[1] I should add that I have opinions about the nginx case in particular nonetheless: https://github.com/NixOS/nixpkgs/issues/277723
