From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hatch fails to run tests in empty project created with hatch new
Date: Sun, 25 Aug 2024 23:13:17 +0000
Message-ID: <337123.c2309033334@nixpkgs.nixlore.dev>
In-Reply-To: <337123@nixpkgs.nixlore.dev>
References: <337123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337123#issuecomment-2309033334
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to create an empty project. Running `hatch test` anywhere gives
```
╭─────────────────────────────── Traceback (most recent call last) ────────────────────────────────╮
│ /nix/store/22cay62w09aqx2rwn1ddbnkia79qm0s1-hatch-1.12.0/lib/python3.12/site-packages/hatch/cli/ │
│ __init__.py:221 in main                                                                          │
│                                                                                                  │
│   218                                                                                            │
│   219 def main():  # no cov                                                                      │
│   220 │   try:                                                                                   │
│ ❱ 221 │   │   hatch(prog_name='hatch', windows_expand_args=False)                                │
│   222 │   except Exception:  # noqa: BLE001                                                      │
│   223 │   │   import sys                                                                         │
│   224                                                                                            │
│                                                                                                  │
│ /nix/store/3k6fxb2pr96xdv5nbhcd50hfzhg4vq2b-python3.12-click-8.1.7/lib/python3.12/site-packages/ │
│ click/core.py:1157 in __call__                                                                   │
│                                                                                                  │
│ /nix/store/3k6fxb2pr96xdv5nbhcd50hfzhg4vq2b-python3.12-click-8.1.7/lib/python3.12/site-packages/ │
│ click/core.py:1078 in main                                                                       │
│                                                                                                  │
│ /nix/store/3k6fxb2pr96xdv5nbhcd50hfzhg4vq2b-python3.12-click-8.1.7/lib/python3.12/site-packages/ │
│ click/core.py:1688 in invoke                                                                     │
│                                                                                                  │
│ /nix/store/3k6fxb2pr96xdv5nbhcd50hfzhg4vq2b-python3.12-click-8.1.7/lib/python3.12/site-packages/ │
│ click/core.py:1434 in invoke                                                                     │
│                                                                                                  │
│ /nix/store/3k6fxb2pr96xdv5nbhcd50hfzhg4vq2b-python3.12-click-8.1.7/lib/python3.12/site-packages/ │
│ click/core.py:783 in invoke                                                                      │
│                                                                                                  │
│ /nix/store/3k6fxb2pr96xdv5nbhcd50hfzhg4vq2b-python3.12-click-8.1.7/lib/python3.12/site-packages/ │
│ click/decorators.py:33 in new_func                                                               │
│                                                                                                  │
│ /nix/store/22cay62w09aqx2rwn1ddbnkia79qm0s1-hatch-1.12.0/lib/python3.12/site-packages/hatch/cli/ │
│ test/__init__.py:163 in test                                                                     │
│                                                                                                  │
│   160 │   if cover:                                                                              │
│   161 │   │   patched_coverage.write_config_file()                                               │
│   162 │                                                                                          │
│ ❱ 163 │   for context in app.runner_context(selected_envs, ignore_compat=multiple_possible, di   │
│   164 │   │   internal_arguments: list[str] = list(context.env.config.get('extra-args', []))     │
│   165 │   │                                                                                      │
│   166 │   │   if not context.env.config.get('randomize', randomize):                             │
│                                                                                                  │
│ /nix/store/22cay62w09aqx2rwn1ddbnkia79qm0s1-hatch-1.12.0/lib/python3.12/site-packages/hatch/cli/ │
│ application.py:226 in runner_context                                                             │
│                                                                                                  │
│   223 │   │   │   │                                                                              │
│   224 │   │   │   │   self.prepare_environment(environment)                                      │
│   225 │   │   │   │   with EnvVars(context.env_vars):                                            │
│ ❱ 226 │   │   │   │   │   self.run_shell_commands(context)                                       │
│   227 │   │                                                                                      │
│   228 │   │   if incompatible:                                                                   │
│   229 │   │   │   num_incompatible = len(incompatible)                                           │
│                                                                                                  │
│ /nix/store/22cay62w09aqx2rwn1ddbnkia79qm0s1-hatch-1.12.0/lib/python3.12/site-packages/hatch/cli/ │
│ application.py:158 in run_shell_commands                                                         │
│                                                                                                  │
│   155 │   │   │   self.env_metadata.update_dependency_hash(environment, new_dep_hash)            │
│   156 │                                                                                          │
│   157 │   def run_shell_commands(self, context: ExecutionContext) -> None:                       │
│ ❱ 158 │   │   with context.env.command_context():                                                │
│   159 │   │   │   try:                                                                           │
│   160 │   │   │   │   resolved_commands = list(context.env.resolve_commands(context.shell_comm   │
│   161 │   │   │   except Exception as e:  # noqa: BLE001                                         │
│                                                                                                  │
│ /nix/store/04gg5w1s662l329a8kh9xcwyp0k64v5a-python3-3.12.4/lib/python3.12/contextlib.py:137 in   │
│ __enter__                                                                                        │
│                                                                                                  │
│   134 │   │   # they are only needed for recreation, which is not possible anymore               │
│   135 │   │   del self.args, self.kwds, self.func                                                │
│   136 │   │   try:                                                                               │
│ ❱ 137 │   │   │   return next(self.gen)                                                          │
│   138 │   │   except StopIteration:                                                              │
│   139 │   │   │   raise RuntimeError("generator didn't yield") from None                         │
│   140                                                                                            │
│                                                                                                  │
│ /nix/store/22cay62w09aqx2rwn1ddbnkia79qm0s1-hatch-1.12.0/lib/python3.12/site-packages/hatch/env/ │
│ virtual.py:223 in command_context                                                                │
│                                                                                                  │
│   220 │                                                                                          │
│   221 │   @contextmanager                                                                        │
│   222 │   def command_context(self):                                                             │
│ ❱ 223 │   │   with self.safe_activation():                                                       │
│   224 │   │   │   yield                                                                          │
│   225 │                                                                                          │
│   226 │   def construct_pip_install_command(self, args: list[str]):                              │
│                                                                                                  │
│ /nix/store/04gg5w1s662l329a8kh9xcwyp0k64v5a-python3-3.12.4/lib/python3.12/contextlib.py:137 in   │
│ __enter__                                                                                        │
│                                                                                                  │
│   134 │   │   # they are only needed for recreation, which is not possible anymore               │
│   135 │   │   del self.args, self.kwds, self.func                                                │
│   136 │   │   try:                                                                               │
│ ❱ 137 │   │   │   return next(self.gen)                                                          │
│   138 │   │   except StopIteration:                                                              │
│   139 │   │   │   raise RuntimeError("generator didn't yield") from None                         │
│   140                                                                                            │
│                                                                                                  │
│ /nix/store/22cay62w09aqx2rwn1ddbnkia79qm0s1-hatch-1.12.0/lib/python3.12/site-packages/hatch/env/ │
│ virtual.py:457 in safe_activation                                                                │
│                                                                                                  │
│   454 │   │   # - This environment                                                               │
│   455 │   │   # - UV                                                                             │
│   456 │   │   # - User-defined environment variables                                             │
│ ❱ 457 │   │   with self.get_env_vars(), self.expose_uv(), self:                                  │
│   458 │   │   │   yield                                                                          │
│   459                                                                                            │
│                                                                                                  │
│ /nix/store/22cay62w09aqx2rwn1ddbnkia79qm0s1-hatch-1.12.0/lib/python3.12/site-packages/hatch/util │
│ s/structures.py:38 in __enter__                                                                  │
│                                                                                                  │
│   35 │                                                                                           │
│   36 │   def __enter__(self) -> None:                                                            │
│   37 │   │   os.environ.clear()                                                                  │
│ ❱ 38 │   │   os.environ.update(self)                                                             │
│   39 │                                                                                           │
│   40 │   def __exit__(                                                                           │
│   41 │   │   self, exc_type: type[BaseException] | None, exc_value: BaseException | None, tra    │
│ in update:982                                                                                    │
│ in __setitem__:719                                                                               │
│ in encode:793                                                                                    │
╰──────────────────────────────────────────────────────────────────────────────────────────────────╯
TypeError: str expected, not NoneType
```
