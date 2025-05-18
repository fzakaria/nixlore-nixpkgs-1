From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gaphor
Date: Sun, 18 May 2025 12:40:26 +0000
Message-ID: <291281.c2888968102@nixpkgs.nixlore.dev>
In-Reply-To: <291281@nixpkgs.nixlore.dev>
References: <291281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291281#issuecomment-2888968102
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this issue is still relevant. We now have Gaphor 3.0.0 in unstable, and there appears to be no build problem anymore.

However, the Gaphor application hangs immediately when clicking on any option of the welcome screen due to a `ModuleNotFoundError`:
```python
...
  File "/nix/store/fmkh4awi32zg6ngv2m0hxxfvkqv3s5wj-gaphor-3.0.0/lib/python3.12/site-packages/gaphor/ui/elementeditor.py", line 33, in <module>
    from gaphor.ui.modelmerge import ModelMerge
  File "/nix/store/fmkh4awi32zg6ngv2m0hxxfvkqv3s5wj-gaphor-3.0.0/lib/python3.12/site-packages/gaphor/ui/modelmerge/__init__.py", line 3, in <module>
    from gaphor.ui.modelmerge.editor import ModelMerge
  File "/nix/store/fmkh4awi32zg6ngv2m0hxxfvkqv3s5wj-gaphor-3.0.0/lib/python3.12/site-packages/gaphor/ui/modelmerge/editor.py", line 3, in <module>
    from gaphas.decorators import nonrecursive
ModuleNotFoundError: No module named 'gaphas.decorators'
```
The root cause is that Gaphor [requires gaphas<5](https://github.com/gaphor/gaphor/blob/3.0.0/pyproject.toml#L38), but versions 5.0.0 and 5.0.3 are installed.

Notify @WolfangAukang, @mweinelt

## Related

- #397361
- #387263
- https://github.com/NixOS/nixpkgs/pull/378026#issuecomment-2657377813
