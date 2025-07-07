From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: makehuman
Date: Mon, 07 Jul 2025 15:11:11 +0000
Message-ID: <422450.c3045570121@nixpkgs.nixlore.dev>
In-Reply-To: <422450@nixpkgs.nixlore.dev>
References: <422450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422450#issuecomment-3045570121
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I appear to have stumbled upon an other issue. Applying the patch makes it compile, however when I run it I get
> 
> ```
> QT.VERSION: 5.15.17
> QT.JPG_SUPPORT: supported
> QT.SVG_SUPPORT: supported
> QT.PLUGIN_PATH: /home/elfahor/.config/emacs/lib/qt-5.15.17/plugins:/run/wrappers/lib/qt-5.15.17/plugins:/home/elfaho5.15.17/plugins:/etc/profiles/per-user/elfahor/lib/qt-5.15.17/plugins:/nix/var/nix/profiles/default/lib/qt-5.15.17/pib/qt-5.15.17/plugins:/nix/store/0fk0fmlci7v3fbxql2rwzrdqwv2qsii7-qtdeclarative-5.15.17-bin/lib/qt-5.15.17/plugins:/kxm5fg8-qtbase-5.15.17-bin/lib/qt-5.15.17/plugins:/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin
> QT.PLUGIN_PATH_ENV: /nix/store/pvapgkdcfifmkqz66c66chxkh5g5gizq-qtwayland-5.15.17-bin/lib/qt-5.15.17/plugins:/nix/sthiacq7ns9-qtsvg-5.15.17-bin/lib/qt-5.15.17/plugins:/nix/store/fhx8xnj20vwx2bqmkrmn699vjkxm5fg8-qtbase-5.15.17-bin/li/0fk0fmlci7v3fbxql2rwzrdqwv2qsii7-qtdeclarative-5.15.17-bin/lib/qt-5.15.17/plugins:/nix/store/y5x7x74j35vm6y3h3nj32pt-5.15.17/plugins
> QT.CONF: NOT PRESENT
> PYOPENGL.VERSION: 3.1.9
> NOSHADERS: not set
> NOSAMPLEBUFFERS: not set
> GL.VENDOR: Intel
> GL.RENDERER: Mesa Intel(R) HD Graphics 620 (KBL GT2)
> GL.VERSION: 4.6 (Compatibility Profile) Mesa 25.1.4
> 4.60
> GLSL.VERSION: 4.60
> GL.EXTENSION: GL_ARB_multisample not available (0x samples)
> Creating new texture for image data/textures/texture_notfound.png.
> GL.EXTENSION: GL_ARB_texture_non_power_of_two not available
> initTexture: 256, 256, False
> Setting language to english
> Incompatible MakeHuman settings (version 1.2.0) detected (expected 1.3.0). Loading default settings.
> Setting language to english
> Initializing default theme first.
> Theme default version 1.2.0
> Loaded theme data/themes/default.mht
> Using Qt system style fusion
> Loading human
> Loading binary mesh data/3dobjs/base.npz.
> NPZ-File: maxmimum number of faces for one vertex: 5
> Loading material from file data/skins/default.mhmat
> Exception during event onStart
> Traceback (most recent call last):
>   File "/nix/store/7ffrjfxwsmbjk3a6cd8ddhm1h8nj4kda-makehuman-1.3.0/opt/makehuman/core/events3d.py", line 211, in callEvent
>     method(event)
>     ~~~~~~^^^^^^^
>   File "/nix/store/7ffrjfxwsmbjk3a6cd8ddhm1h8nj4kda-makehuman-1.3.0/opt/makehuman/core/mhmain.py", line 857, in onStart
>     self.startupSequence()
>     ~~~~~~~~~~~~~~~~~~~~^^
>   File "/nix/store/7ffrjfxwsmbjk3a6cd8ddhm1h8nj4kda-makehuman-1.3.0/opt/makehuman/core/mhmain.py", line 777, in startupSequence
>     self.loadHuman()
>     ~~~~~~~~~~~~~~^^
>   File "/nix/store/7ffrjfxwsmbjk3a6cd8ddhm1h8nj4kda-makehuman-1.3.0/opt/makehuman/core/mhmain.py", line 414, in loadHuman
>     self.selectedHuman = self.addObject(human.Human(files3d.loadMesh(mh.getSysDataPath("3dobjs/base.obj"), maxFaces = 5)))
>                                         ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/7ffrjfxwsmbjk3a6cd8ddhm1h8nj4kda-makehuman-1.3.0/opt/makehuman/apps/human.py", line 89, in __init__
>     self.material = material.fromFile(getSysDataPath('skins/default.mhmat'))
>                     ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/7ffrjfxwsmbjk3a6cd8ddhm1h8nj4kda-makehuman-1.3.0/opt/makehuman/shared/material.py", line 1406, in fromFile
>     mat.fromFile(filename)
>     ~~~~~~~~~~~~^^^^^^^^^^
>   File "/nix/store/7ffrjfxwsmbjk3a6cd8ddhm1h8nj4kda-makehuman-1.3.0/opt/makehuman/shared/material.py", line 487, in fromFile
>     self.configureShading(diffuse=shaderConfig_diffuse, bump=shaderConfig_bump, normal=shaderConfig_normal, displacement=shaderConfig_displacement, spec=shaderConfig_spec, vertexColors=shaderConfig_vertexColors, transparency=shaderConfig_transparency, ambientOcclusion=shaderConfig_ambientOcclusion)
>     ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/7ffrjfxwsmbjk3a6cd8ddhm1h8nj4kda-makehuman-1.3.0/opt/makehuman/shared/material.py", line 947, in configureShading
>     self._updateShaderConfig()
>     ~~~~~~~~~~~~~~~~~~~~~~~~^^
>   File "/nix/store/7ffrjfxwsmbjk3a6cd8ddhm1h8nj4kda-makehuman-1.3.0/opt/makehuman/shared/material.py", line 984, in _updateShaderConfig
>     bump = self._shaderConfig['bump'] and self.supportsBump()
>                                           ~~~~~~~~~~~~~~~~~^^
>   File "/nix/store/7ffrjfxwsmbjk3a6cd8ddhm1h8nj4kda-makehuman-1.3.0/opt/makehuman/shared/material.py", line 879, in supportsBump
>     if self.shaderObj and result:
>        ^^^^^^^^^^^^^^
>   File "/nix/store/7ffrjfxwsmbjk3a6cd8ddhm1h8nj4kda-makehuman-1.3.0/opt/makehuman/shared/material.py", line 1044, in shaderObj
>     return self.getShaderObj()
>            ~~~~~~~~~~~~~~~~~^^
>   File "/nix/store/7ffrjfxwsmbjk3a6cd8ddhm1h8nj4kda-makehuman-1.3.0/opt/makehuman/shared/material.py", line 1040, in getShaderObj
>     return shader.getShader(shaderPath, self.shaderDefines)
>            ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/7ffrjfxwsmbjk3a6cd8ddhm1h8nj4kda-makehuman-1.3.0/opt/makehuman/lib/shader.py", line 538, in getShader
>     shader = Shader(path, defines)
>   File "/nix/store/7ffrjfxwsmbjk3a6cd8ddhm1h8nj4kda-makehuman-1.3.0/opt/makehuman/lib/shader.py", line 326, in __init__
>     self.initShader()
>     ~~~~~~~~~~~~~~~^^
>   File "/nix/store/7ffrjfxwsmbjk3a6cd8ddhm1h8nj4kda-makehuman-1.3.0/opt/makehuman/lib/shader.py", line 453, in initShader
>     self.updateUniforms()
>     ~~~~~~~~~~~~~~~~~~~^^
>   File "/nix/store/7ffrjfxwsmbjk3a6cd8ddhm1h8nj4kda-makehuman-1.3.0/opt/makehuman/lib/shader.py", line 478, in updateUniforms
>     for uniform in self.getUniforms():
>                    ~~~~~~~~~~~~~~~~^^
>   File "/nix/store/7ffrjfxwsmbjk3a6cd8ddhm1h8nj4kda-makehuman-1.3.0/opt/makehuman/lib/shader.py", line 461, in getUniforms
>     if not name:
>            ^^^^
> ValueError: The truth value of an array with more than one element is ambiguous. Use a.any() or a.all()
> ```
> 
> I'm not sure whether it is related. Do you get a similar problem [@LuNeder](https://github.com/LuNeder) ?

Yeah, same. Seems to also be an upstream issue, https://github.com/makehumancommunity/makehuman/issues/272. It seems that forcing an old python version might fix this, but I haven’t tried yet.

I believe that could be done with like

```nix
let
  python3 = python311;
  python3Packages = python311Packages;
in
  …
```

Or something like that, not sure what version tho bc I have no idea which python version we’re at right now.

I also [need to force python 3.11](https://github.com/LuNeder/compiz-reloaded-nix/blob/774f201dc9ff9008eec7b4ebd0c01f964c7e6e3f/flake.nix#L22) for Compiz on my package ([lots of nixpkgs packages had to do that too](https://github.com/NixOS/nixpkgs/blob/81f3c6522818238b064db50b9b38eb08f0125b02/pkgs/development/libraries/hamlib/default.nix#L22) bc 3.12 broke a bunch of stuff back then (semantic versioning be damned I guess)), but it’s a flake so it might be a bit different from the nixpkgs’ 'by-name' packages since those are imported into nixpkgs automatically. I think the let thing should be enough on this case.
