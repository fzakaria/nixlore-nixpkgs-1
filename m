From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] crystal: 1.11 -> 1.14
Date: Sun, 20 Oct 2024 22:11:57 +0000
Message-ID: <303173.c2425251727@nixpkgs.nixlore.dev>
In-Reply-To: <303173@nixpkgs.nixlore.dev>
References: <303173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303173#issuecomment-2425251727
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to fail during `checkPhase` from the following:
```crystal
In lib/markd/src/markd/renderers/html_renderer.cr:238:7

 238 | {% if Crystal::VERSION < "1.2.0" %}
       ^
Warning: expanding macro


There was a problem expanding macro 'macro_140735611328032'

Called macro defined in lib/markd/src/markd/renderers/html_renderer.cr:238:7

 238 | {% if Crystal::VERSION < "1.2.0" %}

Which expanded to:

   1 | 
 > 2 |         title = URI.encode(node.first_child.text)
   3 |         @output_io << %(<a id="anchor-) << title << %(" class="anchor" href="#anchor-) << title << %("></a>)
   4 |       
Warning: Deprecated URI.encode. Use `.encode_path` instead.

A total of 1 warnings were found.
```
Could add `doCheck = false;` since it'd also reduce the build time a bit.
