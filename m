From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: Improve layer sharing for large images
Date: Sat, 06 Sep 2025 11:38:17 +0000
Message-ID: <355189.c3261923532@nixpkgs.nixlore.dev>
In-Reply-To: <355189@nixpkgs.nixlore.dev>
References: <355189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355189#issuecomment-3261923532
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Test case with a large docker image:
>
> ```nix
> { pkgs ? import p/nixpkgs { } }:
> 
> pkgs.dockerTools.streamLayeredImage {
>   name = "test-auto-layer";
>   debug = true;
>   contents = with pkgs; [ aider-chat ];
> }
> ```
As of this most recent push this fails with:
```
loading json from flatten_references_graph_arg.json
references_graph [{'closureSize': 36690272, 'narHash': 'sha256:1b3sl6w8szl33g690nm7dxqag6kz5n99ly3aj9083w3s4s8wr700', 'narSize': 3865640, 'path': '/nix/store/04nmyhvycjlqbw72pbqh33z329pxpl99-xeve-0.5.1-lib', 'refere>
pipeline [['/nix/store/x29jda6pzgqxikywxh20h4372vviy3fq-hwdata-0.398'], ['/nix/store/pvs3ykknizcynz1lws7y20z9ixa6nf3i-xkeyboard-config-2.45'], ['/nix/store/awwg04cyg43acc6chz50spf3w963qnl0-iso-codes-4.18.0'], ['/nix>
exclude_paths ['/nix/store/7chqxlvd6jz3r9902ap2j3pc05qkz8bk-test-auto-layer-base.json', '/nix/store/0r7rsfnpynhlc8kbyl396gfx2w4dpmsf-test-auto-layer-customisation-layer']
references_graph <map object at 0x7ffef43385e0>
path_to_size_dict {'/nix/store/rx9i33hl3rrd0qkaciznpiw7bmrz4i90-wildmidi.cfg': 264, '/nix/store/h5f0zw8gp3fsrzldsi9x2j29gqz6dv4h-getent-glibc-2.40-66': 528, '/nix/store/f5l2j6li0zsyiblf55y9ys139zcyp07b-python3.12-gr>
pipeline [['/nix/store/x29jda6pzgqxikywxh20h4372vviy3fq-hwdata-0.398'], ['/nix/store/pvs3ykknizcynz1lws7y20z9ixa6nf3i-xkeyboard-config-2.45'], ['/nix/store/awwg04cyg43acc6chz50spf3w963qnl0-iso-codes-4.18.0'], ['/nix>
func_name /nix/store/x29jda6pzgqxikywxh20h4372vviy3fq-hwdata-0.398
args []
func_name in ["over"] False
Traceback (most recent call last):
  File "/nix/store/0si569x31zvygxnknhx42j9s6xdm3d1y-flatten-references-graph-0.1.0/bin/.flatten_references_graph-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/0si569x31zvygxnknhx42j9s6xdm3d1y-flatten-references-graph-0.1.0/lib/python3.13/site-packages/flatten_references_graph/__main__.py", line 44, in main
    print(main_impl(file_path))
          ~~~~~~~~~^^^^^^^^^^^
  File "/nix/store/0si569x31zvygxnknhx42j9s6xdm3d1y-flatten-references-graph-0.1.0/lib/python3.13/site-packages/flatten_references_graph/__main__.py", line 24, in main_impl
    result = flatten_references_graph(
        references_graph,
        pipeline,
        exclude_paths=exclude_paths
    )
  File "/nix/store/0si569x31zvygxnknhx42j9s6xdm3d1y-flatten-references-graph-0.1.0/lib/python3.13/site-packages/flatten_references_graph/flatten_references_graph.py", line 42, in flatten_references_graph
    return create_list_of_lists_of_strings(pipe(
                                           ~~~~^
        pipeline,
        ^^^^^^^^^
        igraph_graph
        ^^^^^^^^^^^^
    ))
    ^
  File "/nix/store/rjh5j9szh2cc02kbck4h2fdfkxwlmlpc-python3.13-toolz-1.0.0/lib/python3.13/site-packages/toolz/functoolz.py", line 304, in __call__
    return self._partial(*args, **kwargs)
           ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/0si569x31zvygxnknhx42j9s6xdm3d1y-flatten-references-graph-0.1.0/lib/python3.13/site-packages/flatten_references_graph/pipe.py", line 72, in pipe
    partial_funcs = list(tlz.map(preapply_func, pipeline))
  File "/nix/store/0si569x31zvygxnknhx42j9s6xdm3d1y-flatten-references-graph-0.1.0/lib/python3.13/site-packages/flatten_references_graph/pipe.py", line 66, in preapply_func
    return funcs[func_name](*args)
           ~~~~~^^^^^^^^^^^
KeyError: '/nix/store/x29jda6pzgqxikywxh20h4372vviy3fq-hwdata-0.398'
```
