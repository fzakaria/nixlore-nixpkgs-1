From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] private-gpt: init at 0.5.0
Date: Fri, 07 Jun 2024 08:27:35 +0000
Message-ID: <305586.c2154349341@nixpkgs.nixlore.dev>
In-Reply-To: <305586@nixpkgs.nixlore.dev>
References: <305586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305586#issuecomment-2154349341
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue now:
```
jun 07 10:24:04 x13 sudo[2780206]: pam_unix(sudo:session): session closed for user root
jun 07 10:24:10 x13 private-gpt[2780127]: 10:24:10.218 [INFO    ] private_gpt.components.llm.llm_component - Initializing the LLM in mode=ollama
jun 07 10:24:11 x13 private-gpt[2780127]: 10:24:11.228 [INFO    ] private_gpt.components.embedding.embedding_component - Initializing the embedding model in mode=ollama
jun 07 10:24:11 x13 private-gpt[2780127]: Traceback (most recent call last):
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 798, in get
jun 07 10:24:11 x13 private-gpt[2780127]:     return self._context[key]
jun 07 10:24:11 x13 private-gpt[2780127]:            ~~~~~~~~~~~~~^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]: KeyError: <class 'private_gpt.ui.ui.PrivateGptUi'>
jun 07 10:24:11 x13 private-gpt[2780127]: During handling of the above exception, another exception occurred:
jun 07 10:24:11 x13 private-gpt[2780127]: Traceback (most recent call last):
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 798, in get
jun 07 10:24:11 x13 private-gpt[2780127]:     return self._context[key]
jun 07 10:24:11 x13 private-gpt[2780127]:            ~~~~~~~~~~~~~^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]: KeyError: <class 'private_gpt.server.ingest.ingest_service.IngestService'>
jun 07 10:24:11 x13 private-gpt[2780127]: During handling of the above exception, another exception occurred:
jun 07 10:24:11 x13 private-gpt[2780127]: Traceback (most recent call last):
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 798, in get
jun 07 10:24:11 x13 private-gpt[2780127]:     return self._context[key]
jun 07 10:24:11 x13 private-gpt[2780127]:            ~~~~~~~~~~~~~^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]: KeyError: <class 'private_gpt.components.embedding.embedding_component.EmbeddingComponent'>
jun 07 10:24:11 x13 private-gpt[2780127]: During handling of the above exception, another exception occurred:
jun 07 10:24:11 x13 private-gpt[2780127]: Traceback (most recent call last):
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/0brhcpidvcqh6s1ax3by3wdn8nzakjr7-python3.11-private-gpt-0.5.0/lib/python3.11/site-packages/private_gpt/components/embedding/embedding_component.py", line 62, in __init__
jun 07 10:24:11 x13 private-gpt[2780127]:     from llama_index.embeddings.ollama import (  # type: ignore
jun 07 10:24:11 x13 private-gpt[2780127]: ModuleNotFoundError: No module named 'llama_index.embeddings.ollama'
jun 07 10:24:11 x13 private-gpt[2780127]: The above exception was the direct cause of the following exception:
jun 07 10:24:11 x13 private-gpt[2780127]: Traceback (most recent call last):
jun 07 10:24:11 x13 private-gpt[2780127]:   File "<frozen runpy>", line 198, in _run_module_as_main
jun 07 10:24:11 x13 private-gpt[2780127]:   File "<frozen runpy>", line 88, in _run_code
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/0brhcpidvcqh6s1ax3by3wdn8nzakjr7-python3.11-private-gpt-0.5.0/lib/python3.11/site-packages/private_gpt/__main__.py", line 5, in <module>
jun 07 10:24:11 x13 private-gpt[2780127]:     from private_gpt.main import app
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/0brhcpidvcqh6s1ax3by3wdn8nzakjr7-python3.11-private-gpt-0.5.0/lib/python3.11/site-packages/private_gpt/main.py", line 6, in <module>
jun 07 10:24:11 x13 private-gpt[2780127]:     app = create_app(global_injector)
jun 07 10:24:11 x13 private-gpt[2780127]:           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/0brhcpidvcqh6s1ax3by3wdn8nzakjr7-python3.11-private-gpt-0.5.0/lib/python3.11/site-packages/private_gpt/launcher.py", line 63, in create_app
jun 07 10:24:11 x13 private-gpt[2780127]:     ui = root_injector.get(PrivateGptUi)
jun 07 10:24:11 x13 private-gpt[2780127]:          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 91, in wrapper
jun 07 10:24:11 x13 private-gpt[2780127]:     return function(*args, **kwargs)
jun 07 10:24:11 x13 private-gpt[2780127]:            ^^^^^^^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 974, in get
jun 07 10:24:11 x13 private-gpt[2780127]:     provider_instance = scope_instance.get(interface, binding.provider)
jun 07 10:24:11 x13 private-gpt[2780127]:                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 91, in wrapper
jun 07 10:24:11 x13 private-gpt[2780127]:     return function(*args, **kwargs)
jun 07 10:24:11 x13 private-gpt[2780127]:            ^^^^^^^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 800, in get
jun 07 10:24:11 x13 private-gpt[2780127]:     instance = self._get_instance(key, provider, self.injector)
jun 07 10:24:11 x13 private-gpt[2780127]:                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 811, in _get_instance
jun 07 10:24:11 x13 private-gpt[2780127]:     return provider.get(injector)
jun 07 10:24:11 x13 private-gpt[2780127]:            ^^^^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 264, in get
jun 07 10:24:11 x13 private-gpt[2780127]:     return injector.create_object(self._cls)
jun 07 10:24:11 x13 private-gpt[2780127]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 998, in create_object
jun 07 10:24:11 x13 private-gpt[2780127]:     self.call_with_injection(init, self_=instance, kwargs=additional_kwargs)
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 1031, in call_with_injection
jun 07 10:24:11 x13 private-gpt[2780127]:     dependencies = self.args_to_inject(
jun 07 10:24:11 x13 private-gpt[2780127]:                    ^^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 91, in wrapper
jun 07 10:24:11 x13 private-gpt[2780127]:     return function(*args, **kwargs)
jun 07 10:24:11 x13 private-gpt[2780127]:            ^^^^^^^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 1079, in args_to_inject
jun 07 10:24:11 x13 private-gpt[2780127]:     instance: Any = self.get(interface)
jun 07 10:24:11 x13 private-gpt[2780127]:                     ^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 91, in wrapper
jun 07 10:24:11 x13 private-gpt[2780127]:     return function(*args, **kwargs)
jun 07 10:24:11 x13 private-gpt[2780127]:            ^^^^^^^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 974, in get
jun 07 10:24:11 x13 private-gpt[2780127]:     provider_instance = scope_instance.get(interface, binding.provider)
jun 07 10:24:11 x13 private-gpt[2780127]:                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 91, in wrapper
jun 07 10:24:11 x13 private-gpt[2780127]:     return function(*args, **kwargs)
jun 07 10:24:11 x13 private-gpt[2780127]:            ^^^^^^^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 800, in get
jun 07 10:24:11 x13 private-gpt[2780127]:     instance = self._get_instance(key, provider, self.injector)
jun 07 10:24:11 x13 private-gpt[2780127]:                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 811, in _get_instance
jun 07 10:24:11 x13 private-gpt[2780127]:     return provider.get(injector)
jun 07 10:24:11 x13 private-gpt[2780127]:            ^^^^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 264, in get
jun 07 10:24:11 x13 private-gpt[2780127]:     return injector.create_object(self._cls)
jun 07 10:24:11 x13 private-gpt[2780127]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 998, in create_object
jun 07 10:24:11 x13 private-gpt[2780127]:     self.call_with_injection(init, self_=instance, kwargs=additional_kwargs)
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 1031, in call_with_injection
jun 07 10:24:11 x13 private-gpt[2780127]:     dependencies = self.args_to_inject(
jun 07 10:24:11 x13 private-gpt[2780127]:                    ^^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 91, in wrapper
jun 07 10:24:11 x13 private-gpt[2780127]:     return function(*args, **kwargs)
jun 07 10:24:11 x13 private-gpt[2780127]:            ^^^^^^^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 1079, in args_to_inject
jun 07 10:24:11 x13 private-gpt[2780127]:     instance: Any = self.get(interface)
jun 07 10:24:11 x13 private-gpt[2780127]:                     ^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 91, in wrapper
jun 07 10:24:11 x13 private-gpt[2780127]:     return function(*args, **kwargs)
jun 07 10:24:11 x13 private-gpt[2780127]:            ^^^^^^^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 974, in get
jun 07 10:24:11 x13 private-gpt[2780127]:     provider_instance = scope_instance.get(interface, binding.provider)
jun 07 10:24:11 x13 private-gpt[2780127]:                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 91, in wrapper
jun 07 10:24:11 x13 private-gpt[2780127]:     return function(*args, **kwargs)
jun 07 10:24:11 x13 private-gpt[2780127]:            ^^^^^^^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 800, in get
jun 07 10:24:11 x13 private-gpt[2780127]:     instance = self._get_instance(key, provider, self.injector)
jun 07 10:24:11 x13 private-gpt[2780127]:                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 811, in _get_instance
jun 07 10:24:11 x13 private-gpt[2780127]:     return provider.get(injector)
jun 07 10:24:11 x13 private-gpt[2780127]:            ^^^^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 264, in get
jun 07 10:24:11 x13 private-gpt[2780127]:     return injector.create_object(self._cls)
jun 07 10:24:11 x13 private-gpt[2780127]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 998, in create_object
jun 07 10:24:11 x13 private-gpt[2780127]:     self.call_with_injection(init, self_=instance, kwargs=additional_kwargs)
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 1040, in call_with_injection
jun 07 10:24:11 x13 private-gpt[2780127]:     return callable(*full_args, **dependencies)
jun 07 10:24:11 x13 private-gpt[2780127]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
jun 07 10:24:11 x13 private-gpt[2780127]:   File "/nix/store/0brhcpidvcqh6s1ax3by3wdn8nzakjr7-python3.11-private-gpt-0.5.0/lib/python3.11/site-packages/private_gpt/components/embedding/embedding_component.py", line 66, in __init__
jun 07 10:24:11 x13 private-gpt[2780127]:     raise ImportError(
jun 07 10:24:11 x13 private-gpt[2780127]: ImportError: Local dependencies not found, install with `poetry install --extras embeddings-ollama`
jun 07 10:24:12 x13 systemd[1]: private-gpt.service: Main process exited, code=exited, status=1/FAILURE
jun 07 10:24:12 x13 systemd[1]: private-gpt.service: Failed with result 'exit-code'.
jun 07 10:24:12 x13 systemd[1]: private-gpt.service: Consumed 6.553s CPU time, no IP traffic.
```
I've been testing plenty of things. I added `llama-index-embeddings-ollama` in: `nativeBuildInputs`, `buildInputs`, `propagatedBuildInputs` and `dependencies`... but it never get found by `private-gpt`.

Something must have changed, maybe @fabaff or @mweinelt can help here? Do you know if something has changed somewhere?
