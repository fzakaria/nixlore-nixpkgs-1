From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.gluonts: init at 0.16.1
Date: Fri, 25 Apr 2025 23:04:20 +0000
Message-ID: <397419.rc2060989159@nixpkgs.nixlore.dev>
In-Reply-To: <397419.rc2060988555@nixpkgs.nixlore.dev>
References: <397419@nixpkgs.nixlore.dev> <397419.rc2060988555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397419#discussion_r2060989159
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gluonts/default.nix b/pkgs/development/python-modules/gluonts/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    # requires `cpflows`, not in Nixpkgs
> +    "test/torch/model"
> +  ];
> +
> +  disabledTests = [
> +    # tries to access network
> +    "test_against_former_evaluator"
> +  ];

No, my bad, it is a plotting issue:
```
>       forecast.plot()

test/model/test_forecast.py:75:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/store/p5v72bf21ya7kwp5kgrc5gcw882xcmir-python3.13-gluonts-0.16.1/lib/python3.13/site-packages/gluonts/model/forecast.py:318: in plot
    ax = maybe.unwrap_or_else(ax, plt.gca)
/nix/store/p5v72bf21ya7kwp5kgrc5gcw882xcmir-python3.13-gluonts-0.16.1/lib/python3.13/site-packages/gluonts/maybe.py:219: in unwrap_or_else
    return box(val).unwrap_or_else(factory)
/nix/store/p5v72bf21ya7kwp5kgrc5gcw882xcmir-python3.13-gluonts-0.16.1/lib/python3.13/site-packages/gluonts/maybe.py:827: in unwrap_or_else
    return fn()
/nix/store/4giv85j8c7p5rzcln6swm9ikx3fqw527-python3.13-matplotlib-3.10.1/lib/python3.13/site-packages/matplotlib/pyplot.py:2774: in gca
    return gcf().gca()
/nix/store/4giv85j8c7p5rzcln6swm9ikx3fqw527-python3.13-matplotlib-3.10.1/lib/python3.13/site-packages/matplotlib/pyplot.py:1108: in gcf
    return figure()
/nix/store/4giv85j8c7p5rzcln6swm9ikx3fqw527-python3.13-matplotlib-3.10.1/lib/python3.13/site-packages/matplotlib/pyplot.py:1042: in figure
    manager = new_figure_manager(
/nix/store/4giv85j8c7p5rzcln6swm9ikx3fqw527-python3.13-matplotlib-3.10.1/lib/python3.13/site-packages/matplotlib/pyplot.py:552: in new_figure_manager
    return _get_backend_mod().new_figure_manager(*args, **kwargs)
/nix/store/4giv85j8c7p5rzcln6swm9ikx3fqw527-python3.13-matplotlib-3.10.1/lib/python3.13/site-packages/matplotlib/backend_bases.py:3501: in new_figure_manager
    return cls.new_figure_manager_given_figure(num, fig)
/nix/store/4giv85j8c7p5rzcln6swm9ikx3fqw527-python3.13-matplotlib-3.10.1/lib/python3.13/site-packages/matplotlib/backend_bases.py:3506: in new_figure_manager_given_figure
    return cls.FigureCanvas.new_manager(figure, num)
/nix/store/4giv85j8c7p5rzcln6swm9ikx3fqw527-python3.13-matplotlib-3.10.1/lib/python3.13/site-packages/matplotlib/backend_bases.py:1783: in new_manager
    return cls.manager_class.create_with_canvas(cls, figure, num)
/nix/store/4giv85j8c7p5rzcln6swm9ikx3fqw527-python3.13-matplotlib-3.10.1/lib/python3.13/site-packages/matplotlib/backend_bases.py:2654: in create_with_canvas
    return cls(canvas_class(figure), num)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = FigureManager object 0x33484c8d0 wrapping NSWindow 0x33397ee20
canvas = FigureCanvas object 0x33497f5d0 wrapping NSView 0x334131760, num = 1

    def __init__(self, canvas, num):
        self._shown = False
        _macosx.FigureManager.__init__(self, canvas)
        icon_path = str(cbook._get_data_path('images/matplotlib.pdf'))
>       _macosx.FigureManager.set_icon(icon_path)
E       RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]

/nix/store/4giv85j8c7p5rzcln6swm9ikx3fqw527-python3.13-matplotlib-3.10.1/lib/python3.13/site-packages/matplotlib/backends/backend_macosx.py:155: RuntimeError
```
