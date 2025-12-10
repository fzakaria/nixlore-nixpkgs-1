From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cohttp: 5.3.1 -> 6.2.0 and init cohttp-eio
Date: Wed, 10 Dec 2025 10:37:01 +0000
Message-ID: <411517.c3636430855@nixpkgs.nixlore.dev>
In-Reply-To: <411517@nixpkgs.nixlore.dev>
References: <411517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411517#issuecomment-3636430855
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

imo this bump is quite complex and we might need to add `version` to args (and pin multiple versions of cohttp similar to ppxlib) so that other packages can override cohttp to an earlier version if they haven't migrated to the latest version

some other nit:

- `duneVersion = "3";` is not needed anymore
- we should move all `rec` usage to `finalAttrs` pattern
- in general i don't really like the use of `pre*` `post*` hooks (`postPatch` here) in nixpkgs cause i think those are meant to be used in downstream deps for overriding, and maintaining `substituteInPlace` is not as intuitive as overriding `cohttp` to an earlier version so that the package can compile without modification

i'd wait for @vbgl's say on this

btw 6.2.0 was released about a week ago

https://github.com/mirage/ocaml-cohttp/releases/tag/v6.2.0

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411517`
Commit: `740d53830f727ccccbf3139572eb0a2151cc47aa`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- comby
- ocamlPackages.bonsai
- ocamlPackages.eliom
- ocamlPackages.ocsigen-start
- ocamlPackages.ocsigen-toolkit

  :x: 5 packages failed to build:

- ocamlPackages.async_rpc_websocket
- ocamlPackages.cohttp_async_websocket
- ocamlPackages.cohttp_static_handler
- ocamlPackages.magic-trace
- ocamlPackages.paf-cohttp

  :white_check_mark: 33 packages built:

- dune-release
- gradescope-submit
- nixpkgs-manual
- ocamlPackages.cohttp
- ocamlPackages.cohttp-async
- ocamlPackages.cohttp-eio
- ocamlPackages.cohttp-lwt
- ocamlPackages.cohttp-lwt-jsoo
- ocamlPackages.cohttp-lwt-unix
- ocamlPackages.cohttp-top
- ocamlPackages.curly
- ocamlPackages.get-activity
- ocamlPackages.get-activity-lib
- ocamlPackages.github
- ocamlPackages.github-jsoo
- ocamlPackages.github-unix
- ocamlPackages.gitlab
- ocamlPackages.gitlab-jsoo
- ocamlPackages.gitlab-unix
- ocamlPackages.graphql-cohttp
- ocamlPackages.http
- ocamlPackages.irmin-git
- ocamlPackages.irmin-graphql
- ocamlPackages.irmin-mirage-git
- ocamlPackages.irmin-mirage-graphql
- ocamlPackages.letsencrypt-app
- ocamlPackages.ocsigen_server
- ocamlPackages.ocsipersist-pgsql-config
- ocamlPackages.ocsipersist-sqlite-config
- ocamlPackages.telegraml
- ocamlPackages.webmachine
- opam-publish
- seppo

---

Error logs: `x86_64-linux`

ocamlPackages.cohttp_async_websocket
<pre>     File &quot;cohttp/src/s.ml&quot;, line 36, characters 2-9: Expected declaration
     The type conn is required but not provided
     File &quot;cohttp/src/s.ml&quot;, line 39, characters 2-11: Expected declaration
     The value refill is required but not provided
     File &quot;cohttp/src/s.ml&quot;, line 42, characters 2-37: Expected declaration
     The value with_input_buffer is required but not provided
     File &quot;cohttp/src/s.ml&quot;, lines 44-45, characters 2-60:
       Expected declaration
     The value read_line is required but not provided
     File &quot;cohttp/src/s.ml&quot;, line 47, characters 2-39: Expected declaration
     The value read is required but not provided
     File &quot;cohttp/src/s.ml&quot;, line 52, characters 2-34: Expected declaration
     The value write is required but not provided
     File &quot;cohttp/src/s.ml&quot;, line 59, characters 2-36: Expected declaration
     The value flush is required but not provided
     File &quot;cohttp/src/s.ml&quot;, line 63, characters 2-26: Expected declaration
Done: 84% (64/76, 12 left, 1 failed) (jobs: 1)

Done: 84% (64/76, 12 left, 1 failed) (jobs: 1)
                                              </pre>

ocamlPackages.cohttp_static_handler
<pre>                 ^^^^^^^^^^^
Alert deprecated: module Cohttp_async.Request
Use Cohttp.Request directly

File &quot;src/cohttp_static_handler.ml&quot;, line 59, characters 2-46:
59 |   Cohttp_async.Server.respond_with_file ?flush ?headers ?error_body filename
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Error: The function Cohttp_async.Server.respond_with_file has type
         ?headers:Http.Header.t -&gt;
         ?error_body:string -&gt;
         string -&gt; Cohttp_async.Server.response Async_kernel.Deferred.t
       It is applied to too many arguments
File &quot;src/cohttp_static_handler.ml&quot;, line 59, characters 41-46:
59 |   Cohttp_async.Server.respond_with_file ?flush ?headers ?error_body filename
                                              ^^^^^
  This extra argument is not expected.
Done: 68% (26/38, 12 left, 1 failed) (jobs: 1)

Done: 68% (26/38, 12 left, 1 failed) (jobs: 1)
                                              </pre>

ocamlPackages.paf-cohttp
<pre>File &quot;lib/paf_cohttp.ml&quot;, line 1:
Error: The implementation lib/paf_cohttp.ml
       does not match the interface lib/paf_cohttp.mli:
       The type io is required but not provided
       File &quot;cohttp-lwt/src/s.ml&quot;, line 206, characters 11-32:
         Expected declaration
       The type with_context is required but not provided
       File &quot;cohttp-lwt/src/s.ml&quot;, line 208, characters 11-48:
         Expected declaration
       The type body is required but not provided
       File &quot;cohttp-lwt/src/s.ml&quot;, line 207, characters 11-29:
         Expected declaration
       The value map_context is required but not provided
       File &quot;cohttp/src/client.ml&quot;, line 8, characters 2-68:
         Expected declaration
       The value set_cache is required but not provided
       File &quot;cohttp-lwt/src/s.ml&quot;, line 210, characters 2-30:
         Expected declaration
Done: 64% (22/34, 12 left, 1 failed) (jobs: 1)
                                              </pre>
