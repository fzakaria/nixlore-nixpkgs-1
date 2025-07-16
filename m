From: "joshprk" <joshprk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Wed, 16 Jul 2025 01:50:16 +0000
Message-ID: <412029.c3076455818@nixpkgs.nixlore.dev>
In-Reply-To: <412029@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#issuecomment-3076455818
X-GitHub-Login: joshprk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do agree that it would be nicer if there weren't any curlies there.
>
> At the level of `kdl-rs` (which `jsonkdl` uses), there is a distinction between elided and empty children (`children: Option<KdlDocument>`), because it deals with concrete syntax trees and needs to know whether there are any curly braces physically. When generating the kdl document in `jsonkdl`, if `children` is an empty array, then the children are set to an empty document, but if the key is missing from the json document, then the children are not set all. @joshprk is this intended behaviour? because to be honest, that's totally sane and reasonable of `jsonkdl` to do. If it always generated elided children, when the input was an empty array, then there would be no way to _explicitly_ get one or the other. Maybe that's fine? `jsonkdl` doesn't really expose any other concrete syntax choices; but it also makes sense as-is.
>
> At the nixpkgs level, we should absolutely not expose this distinction: it does not matter a single bit to the meaning of the kdl document, and we likewise don't expose the ability to insert comments. But if we assume jsonkdl wants that behaviour, it might be reasonable to remove the `children` key from whatever we pass to it, if a node has an empty childrens' array.
>
> also none of this matters lol. it makes zero difference. i'm bikeshedding over the _formatting_ of a _generated file_
>
> and for that matter, either way is wrong! in e.g. niri, there are many nodes that represent "sections" of the config. such as the `environment {}` section to declare environment variables. by eliding the curlies, you get a config that just mentions the single word `environment` somewhere. the application-specific way to format this is _with_ the curlies (or the node can be omitted entirely), which reads as "oh, no environment variables are set". but just `environment` without curlies is kind of baffling.

Yes, those curlies are only created if children are set as shown [here](https://github.com/joshprk/jsonkdl/blob/71aa7e6448a88a6ce9344d8cb4cb7cef2a9651e6/src/convert.rs#L127). If a change is necessary, let me know. For most formatting decisions, I've deferred to kdl-rs since they have a neat `autoformat` function.

EDIT: I don't mind either way what kind of formatting it is :p.

An example of the without curlies is:
```json
[
  {
    "name": "types",
    "arguments": [123, "hello", true, null, {"value": false, "type": "bool"}]
  }
]
```
Which generates KDLv2 output:
```kdl
types 123 hello #true #null (bool)#false
```
