From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Canaille: Web frontend not configurable, CLI crashes
Date: Wed, 29 Jan 2025 09:59:25 +0000
Message-ID: <377713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377713
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

Reported by @leenaars:

> The web frontend does go up, but you cannot configure it - and the CLI gives this error.
>
> (I used directly from 24.11, very recently there was a new Canaille release but
that doesn't seem relevant). It isn't really clear how I could test from ngipkgs ...
>
>
> ```log
> raise LookupError(f"the converter {converter_name!r} does not exist")
> LookupError: the converter 'user' does not exist
> ```
### Steps to reproduce
```nix
{
   canaille.enable = true;
}
```
### Expected behaviour

CLI shouldn't crash

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
File "/nix/store/zhkmdmsx6yw44qkk5pcvcggbigi0s6pv-canaille-0.0.56/bin/.canaille-wrapped", line 9, in <module>
 sys.exit(cli())
          ^^^^^
File "/nix/store/4kzggiqkbcybnkggizk2a9pw8zfd2zr9-python3.12-click-8.1.7/lib/python3.12/site-packages/click/core.py", line 1157, in __call__
 return self.main(*args, **kwargs)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^
File "/nix/store/4kzggiqkbcybnkggizk2a9pw8zfd2zr9-python3.12-click-8.1.7/lib/python3.12/site-packages/click/core.py", line 1078, in main
 rv = self.invoke(ctx)
      ^^^^^^^^^^^^^^^^
File "/nix/store/4kzggiqkbcybnkggizk2a9pw8zfd2zr9-python3.12-click-8.1.7/lib/python3.12/site-packages/click/core.py", line 1688, in invoke
 return _process_result(sub_ctx.command.invoke(sub_ctx))
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
File "/nix/store/4kzggiqkbcybnkggizk2a9pw8zfd2zr9-python3.12-click-8.1.7/lib/python3.12/site-packages/click/core.py", line 1434, in invoke
 return ctx.invoke(self.callback, **ctx.params)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
File "/nix/store/4kzggiqkbcybnkggizk2a9pw8zfd2zr9-python3.12-click-8.1.7/lib/python3.12/site-packages/click/core.py", line 783, in invoke
 return __callback(*args, **kwargs)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^
File "/nix/store/4kzggiqkbcybnkggizk2a9pw8zfd2zr9-python3.12-click-8.1.7/lib/python3.12/site-packages/click/decorators.py", line 33, in new_func
 return f(get_current_context(), *args, **kwargs)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
File "/nix/store/jbfsd62gmlq1ykpz9gkygxi1kh232a5i-python3.12-flask-3.0.3/lib/python3.12/site-packages/flask/cli.py", line 383, in decorator
 app = ctx.ensure_object(ScriptInfo).load_app()
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
File "/nix/store/jbfsd62gmlq1ykpz9gkygxi1kh232a5i-python3.12-flask-3.0.3/lib/python3.12/site-packages/flask/cli.py", line 328, in load_app
 app: Flask | None = self.create_app()
                     ^^^^^^^^^^^^^^^^^
File "/nix/store/zhkmdmsx6yw44qkk5pcvcggbigi0s6pv-canaille-0.0.56/lib/python3.12/site-packages/canaille/__init__.py", line 110, in create_app
 setup_blueprints(app)
File "/nix/store/zhkmdmsx6yw44qkk5pcvcggbigi0s6pv-canaille-0.0.56/lib/python3.12/site-packages/canaille/__init__.py", line 42, in setup_blueprints
 app.register_blueprint(canaille.core.endpoints.bp)
File "/nix/store/jbfsd62gmlq1ykpz9gkygxi1kh232a5i-python3.12-flask-3.0.3/lib/python3.12/site-packages/flask/sansio/scaffold.py", line 47, in wrapper_func
 return f(self, *args, **kwargs)
        ^^^^^^^^^^^^^^^^^^^^^^^^
File "/nix/store/jbfsd62gmlq1ykpz9gkygxi1kh232a5i-python3.12-flask-3.0.3/lib/python3.12/site-packages/flask/sansio/app.py", line 595, in register_blueprint
 blueprint.register(self, options)
File "/nix/store/jbfsd62gmlq1ykpz9gkygxi1kh232a5i-python3.12-flask-3.0.3/lib/python3.12/site-packages/flask/sansio/blueprints.py", line 377, in register
 blueprint.register(app, bp_options)
File "/nix/store/jbfsd62gmlq1ykpz9gkygxi1kh232a5i-python3.12-flask-3.0.3/lib/python3.12/site-packages/flask/sansio/blueprints.py", line 335, in register
 deferred(state)
File "/nix/store/jbfsd62gmlq1ykpz9gkygxi1kh232a5i-python3.12-flask-3.0.3/lib/python3.12/site-packages/flask/sansio/blueprints.py", line 434, in <lambda>
 lambda s: s.add_url_rule(
           ^^^^^^^^^^^^^^^
File "/nix/store/jbfsd62gmlq1ykpz9gkygxi1kh232a5i-python3.12-flask-3.0.3/lib/python3.12/site-packages/flask/sansio/blueprints.py", line 110, in add_url_rule
 self.app.add_url_rule(
File "/nix/store/jbfsd62gmlq1ykpz9gkygxi1kh232a5i-python3.12-flask-3.0.3/lib/python3.12/site-packages/flask/sansio/scaffold.py", line 47, in wrapper_func
 return f(self, *args, **kwargs)
        ^^^^^^^^^^^^^^^^^^^^^^^^
File "/nix/store/jbfsd62gmlq1ykpz9gkygxi1kh232a5i-python3.12-flask-3.0.3/lib/python3.12/site-packages/flask/sansio/app.py", line 653, in add_url_rule
 self.url_map.add(rule_obj)
File "/nix/store/zg0p5gjai2ybszr5qmx17wq1f9cyj3dj-python3.12-werkzeug-3.0.6/lib/python3.12/site-packages/werkzeug/routing/map.py", line 177, in add
 rule.bind(self)
File "/nix/store/zg0p5gjai2ybszr5qmx17wq1f9cyj3dj-python3.12-werkzeug-3.0.6/lib/python3.12/site-packages/werkzeug/routing/rules.py", line 581, in bind
 self.compile()
File "/nix/store/zg0p5gjai2ybszr5qmx17wq1f9cyj3dj-python3.12-werkzeug-3.0.6/lib/python3.12/site-packages/werkzeug/routing/rules.py", line 726, in compile
 self._parts.extend(self._parse_rule(rule))
File "/nix/store/zg0p5gjai2ybszr5qmx17wq1f9cyj3dj-python3.12-werkzeug-3.0.6/lib/python3.12/site-packages/werkzeug/routing/rules.py", line 632, in _parse_rule
 convobj = self.get_converter(
           ^^^^^^^^^^^^^^^^^^^
File "/nix/store/zg0p5gjai2ybszr5qmx17wq1f9cyj3dj-python3.12-werkzeug-3.0.6/lib/python3.12/site-packages/werkzeug/routing/rules.py", line 595, in get_converter
 raise LookupError(f"the converter {converter_name!r} does not exist")
LookupError: the converter 'user' does not exist
```
### Additional context

_No response_

### System metadata

.

### Notify maintainers

@erictapen

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377713
