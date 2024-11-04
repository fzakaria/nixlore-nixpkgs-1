From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Mon, 04 Nov 2024 17:05:21 +0000
Message-ID: <353513.rc1828076271@nixpkgs.nixlore.dev>
In-Reply-To: <353513.rc1827334576@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev> <353513.rc1827334576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1828076271
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/redirects.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/redirects.py
> @@ -0,0 +1,238 @@
> [...]
> +                    else:
> +                        divergent_redirects.add(location)
> +        if divergent_redirects:
> +            self._errors.append(DivergentRedirectError(divergent_redirects))
> +        if identifiers_missing_current_outpath:
> +            self._errors.append(InvalidCurrentPathError(identifiers_missing_current_outpath))
> +        if identifiers_without_redirects:
> +            self._errors.append(MissingRedirectError(identifiers_without_redirects))

I thought about something like

```python
def test_validation_catches_specific_condition():
    thing = Thing()
    thing.do_stuff() 
    
    with pytest.raises(RedirectsError) as exc_info:
        thing.validate()
    
    assert exc_info.value.conflicting_anchors != None # or whatever you want to check
```
