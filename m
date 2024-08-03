From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CHADtree broken due to out-of-date pynvim_pp
Date: Sat, 03 Aug 2024 00:10:19 +0000
Message-ID: <331875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331875
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Looks like CHADtree was updated recently, and it needs a new `pynvim_pp`.
```
Traceback (most recent call last):                                                                                                                           
  File "<frozen runpy>", line 198, in _run_module_as_main                                                                                                    
  File "<frozen runpy>", line 88, in _run_code                                                                                                               
  File "/nix/store/z4rvs9hl7kn9q37qvsyr4s7ga1m3fac0-vimplugin-chadtree-2024-07-25/chadtree/__main__.py", line 156, in <module>                               
    arun(init(args.socket, ppid=args.ppid, th=th))                                                                                                           
  File "/nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4/lib/python3.12/asyncio/runners.py", line 194, in run                                      
    return runner.run(main)                                                                                                                                  
           ^^^^^^^^^^^^^^^^                                                                                                                                  
  File "/nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4/lib/python3.12/asyncio/runners.py", line 118, in run                                      
    return self._loop.run_until_complete(task)                                                                                                               
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^                                                                                                               
  File "/nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4/lib/python3.12/asyncio/base_events.py", line 687, in run_until_complete                   
    return future.result()                                                                                                                                   
           ^^^^^^^^^^^^^^^                                                                                                                                   
  File "/nix/store/z4rvs9hl7kn9q37qvsyr4s7ga1m3fac0-vimplugin-chadtree-2024-07-25/chadtree/client.py", line 217, in init                                     
    await gather(wrap_future(die), cont())                                                                                                                   
  File "/nix/store/z4rvs9hl7kn9q37qvsyr4s7ga1m3fac0-vimplugin-chadtree-2024-07-25/chadtree/client.py", line 215, in cont                                     
    await _go(loop, client=client)                                                                                                                           
  File "/nix/store/z4rvs9hl7kn9q37qvsyr4s7ga1m3fac0-vimplugin-chadtree-2024-07-25/chadtree/client.py", line 111, in _go                                      
    settings = await initial_settings(handlers.values())                                                                                                     
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^                                                                                                     
  File "/nix/store/z4rvs9hl7kn9q37qvsyr4s7ga1m3fac0-vimplugin-chadtree-2024-07-25/chadtree/settings/load.py", line 118, in initial                           
    icons, hl_context = load_theme(                                                                                                                          
                        ^^^^^^^^^^^                                                                                                                          
  File "/nix/store/z4rvs9hl7kn9q37qvsyr4s7ga1m3fac0-vimplugin-chadtree-2024-07-25/chadtree/view/load.py", line 69, in load_theme                             
    lsc = parse_lsc(_lsc, discrete_colours=discrete_colours)                                                                                                 
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^                                                                                                 
  File "/nix/store/z4rvs9hl7kn9q37qvsyr4s7ga1m3fac0-vimplugin-chadtree-2024-07-25/chadtree/view/ls_colours.py", line 284, in parse_lsc                       
    key: _parseHLGroup(_parse_styling(val), discrete_colours=discrete_colours)                                                                               
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^                                                                               
  File "/nix/store/z4rvs9hl7kn9q37qvsyr4s7ga1m3fac0-vimplugin-chadtree-2024-07-25/chadtree/view/ls_colours.py", line 270, in _parseHLGroup                   
    group = HLgroup(                                                                                                                                         
            ^^^^^^^^                                                                                                                                         
TypeError: HLgroup.__init__() got an unexpected keyword argument 'gui'
```
`gui` was added to `HLgroup` in https://github.com/ms-jpq/pynvim_pp/commit/f0a1cb889652254026a6bc4349c54367946e0ba1 a week ago.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install CHADtree
2. Try to open the tree view

### Expected behavior
Should work. :)

### Notify maintainers
(Skipping this, since I'm going to push a patch myself.)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.1, NixOS, 24.11 (Vicuna), 24.11.20240731.9f918d6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - channels(john): `""`
 - nixpkgs: `/nix/store/qxf6anli54ij0q1sdlnlgx9hyl658a4v-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331875
