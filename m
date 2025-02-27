From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.genAttrs: make argument's order curry-friendly
Date: Thu, 27 Feb 2025 15:25:12 +0000
Message-ID: <383812.c2688291316@nixpkgs.nixlore.dev>
In-Reply-To: <383812@nixpkgs.nixlore.dev>
References: <383812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383812#issuecomment-2688291316
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, dealing with legacy code is always annoying and entales all the goodies that we all love (a lot of yapping, rewrites etc.). Clearly we don't have an ideal solution because of the "no breaking changes" limitation.

I will say that adding a completely differently named function that does the same thing, but differently, is also going to be confusing for people that doesn't know the lore. And `mapAttrs` & `mapToAttrs` do sound very alike and can be confusing for new users. Though if we go the legacy route and use `genAttrs'` name, then it wouldn't be any better and will in fact make it that much harder to remember which function accepts which order of arguments.

But overall (considering the legacy situation), I don't have any problems with your proposal. I fully agree with 2 of your points. It is actually a better name anyway, because there are almost no `gen` function out there, so practically no one would know they exist, or it won't be the first thing in your mind when you literally want to map list to attrs. Which is why I think it would be even better if we name it that: `mapListToAttrs`.

But to be completely honest, I think the behavior of `mapAttrs'` is what I would think the `mapListToAttrs` will do, i.e., you can choose the key and the value of the attr items. I have no idea what is actually more used `mapAttrs` or `mapAttrs'`, because of course both are better suited for different situations. So I'm feeling torn about the next:

- just alias `genAttrs` to `mapListToAttrs` with reversed argument order, and then maybe add `mapListToAttrs'` that would mimic the `mapAttrs` vs. `mapAttrs'` behavior;
- make a `mapListToAttrs` that would behave like `mapAttrs'`, and maybe we don't really need the `mapAttrs` alternative, if it is used very infrequently.

After all, you can just not change the name:

```nix
mapListToAttrs (name: nameValuePair name "value besed on ${name}") [ "some" "items" ]
```

And this brings me to my other pet peeve: why use `nameValuePair a b` instead of just `{a = b;}`? It feels like an unnecessary overcomplication and we better off without that function. I assume the only thing stopping us from not using it is that people can abuse the fact that you need to return an attrset and cram in some other name/keys (which is basically like a UB?). I don't know where should this be discussed, and is there a point in that.

---

The "return types can't depend on values" convention, I don't think I've heard of it, especially if we consider languages that don't allow for different types to be returned (without a wrapper type/struct). IIUC, the languages that allow function signature overrides do go against that rule if you consider that all overrides are the same function (name). Anyway, this is a slippery slope and this is just something you have to avoid until you can't, and we can avoid it here, but also this isn't so bad. So I'm fine with either solution.
