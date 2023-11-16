From: "365tuwe" <365tuwe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tera-cli: init at 0.2.5
Date: Thu, 16 Nov 2023 10:15:47 +0000
Message-ID: <267852.c1814152420@nixpkgs.nixlore.dev>
In-Reply-To: <267852@nixpkgs.nixlore.dev>
References: <267852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267852#issuecomment-1814152420
X-GitHub-Login: 365tuwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get the following error when running the example from the repo.
>
> ```
> ❯ ./result/bin/tera --template template.tera data.json
> Error: 
>    0: failed to create context
>    1: failed to append file to context
>    2: failed to parse JSON
>    3: expected value at line 1 column 1
> 
> Location:
>    src/wrapped_context.rs:41
> 
>   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ BACKTRACE ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
>   <empty backtrace>
> 
> Run with COLORBT_SHOW_HIDDEN=1 environment variable to disable frame filtering.
> Run with RUST_BACKTRACE=full to include source snippets.
> 
> ❯ cat data.json                                       
> .data.json:
> {
>     "title": "Demo",
>     "users": [
>         {
>             "username": "Alice",
>             "url": "http://example.org/alice",
>             "fav_colors": ["red", "green", "yellow"]
>         },
>         {
>             "username": "Bob",
>             "url": "http://example.org/bob",
>             "fav_colors": ["orange"]
>         }
>     ]
> }
> 
> ❯ cat template.tera     
> .template.tmpl
> <title>{% block title %} {{title}} {% endblock title %}</title>
> 
> <ul>
> {% for user in users -%}
>     <li><a href="{{ user.url }}">{{ user.username }}
>     {{ user.username }} likes {% for color in user.fav_colors -%}{{ color }} {% endfor %}
>     </a></li>
> {% endfor %}
> </ul>
> ```
This is an issue with the example, the first line of the json file makes it invalid. Remove `.data.json:` and you're good.
