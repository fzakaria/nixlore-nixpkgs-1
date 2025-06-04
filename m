From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xformers: mark as broken on darwin
Date: Wed, 04 Jun 2025 08:13:30 +0000
Message-ID: <413817.c2939060247@nixpkgs.nixlore.dev>
In-Reply-To: <413817@nixpkgs.nixlore.dev>
References: <413817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413817#issuecomment-2939060247
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 413817`
Commit: `c14567aad67cf2a63cfec39ef0a0da97aa87fb3d`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.kserve
- python312Packages.kserve.dist
- python313Packages.kserve
- python313Packages.kserve.dist

  :white_check_mark: 10 packages built:

- python312Packages.unsloth
- python312Packages.unsloth.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python312Packages.xformers
- python312Packages.xformers.dist
- python313Packages.vllm
- python313Packages.vllm.dist
- python313Packages.xformers
- python313Packages.xformers.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.kserve
- python312Packages.kserve.dist
- python313Packages.kserve
- python313Packages.kserve.dist

  :white_check_mark: 10 packages built:

- python312Packages.unsloth
- python312Packages.unsloth.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python312Packages.xformers
- python312Packages.xformers.dist
- python313Packages.vllm
- python313Packages.vllm.dist
- python313Packages.xformers
- python313Packages.xformers.dist

---

Error logs: `x86_64-linux`

python312Packages.kserve
<pre>The actor never ran - it was cancelled before it started running.
ERROR test/test_server.py::TestRayServer::test_infer - ray.exceptions.ActorDiedError: The actor died unexpectedly before finishing this task.
        class_name: ProxyActor
        actor_id: 07cc5c034beab0a736f3a2dc01000000
        pid: 2514
        name: SERVE_PROXY_ACTOR-775c8305417384cfe9bc1c6cf7bbfc141158686ca842db7b23d170b9
        namespace: serve
        ip: 127.0.0.1
The actor is dead because it was killed by `ray.kill`.
The actor never ran - it was cancelled before it started running.
ERROR test/test_server.py::TestRayServer::test_list_handler - ray.exceptions.ActorDiedError: The actor died unexpectedly before finishing this task.
        class_name: ProxyActor
        actor_id: c7a83ee0782bfc00fa59443001000000
        pid: 2027
        name: SERVE_PROXY_ACTOR-f9a32f86847f9057df7ac2e57b0d7f2093d3140753718a9167c22529
        namespace: serve
        ip: 127.0.0.1
The actor is dead because it was killed by `ray.kill`.
The actor never ran - it was cancelled before it started running.
======= 1 failed, 348 passed, 22 warnings, 7 errors in 413.49s (0:06:53) =======</pre>

python313Packages.kserve
<pre>The actor never ran - it was cancelled before it started running.
ERROR test/test_server.py::TestRayServer::test_list_handler - ray.exceptions.ActorDiedError: The actor died unexpectedly before finishing this task.
        class_name: ProxyActor
        actor_id: 19813a48230fb626f8dfbd5b01000000
        pid: 2677
        name: SERVE_PROXY_ACTOR-d7f1af059f1c41d76099a35d77b95b15085804337bd9ed375a87b64b
        namespace: serve
        ip: 127.0.0.1
The actor is dead because it was killed by `ray.kill`.
The actor never ran - it was cancelled before it started running.
ERROR test/test_server.py::TestRayServer::test_infer - ray.exceptions.ActorDiedError: The actor died unexpectedly before finishing this task.
        class_name: ProxyActor
        actor_id: 19813a48230fb626f8dfbd5b01000000
        pid: 2677
        name: SERVE_PROXY_ACTOR-d7f1af059f1c41d76099a35d77b95b15085804337bd9ed375a87b64b
        namespace: serve
        ip: 127.0.0.1
The actor is dead because it was killed by `ray.kill`.
The actor never ran - it was cancelled before it started running.
============ 352 passed, 22 warnings, 4 errors in 207.19s (0:03:27) ============</pre>

---

Error logs: `aarch64-linux`

python312Packages.kserve
<pre>        ip: 127.0.0.1
The actor is dead because its worker process has died. Worker exit type: SYSTEM_ERROR Worker exit detail: Worker exits unexpectedly. Worker exits with an exit code 1. The process receives a SIGTERM.
ERROR test/test_server.py::TestRayServer::test_infer - ray.exceptions.ActorDiedError: The actor died unexpectedly before finishing this task.
        class_name: ProxyActor
        actor_id: a43ebe09b0bd48e31e338f5901000000
        pid: 3580
        name: SERVE_PROXY_ACTOR-b3459d6a85fc7d6a0d00227b14f2f57e1788fd407f490ca99807030f
        namespace: serve
        ip: 127.0.0.1
The actor is dead because its worker process has died. Worker exit type: SYSTEM_ERROR Worker exit detail: Worker exits unexpectedly. Worker exits with an exit code None. Traceback (most recent call last):
  File "python/ray/_raylet.pyx", line 2300, in ray._raylet.task_execution_handler
  File "python/ray/_raylet.pyx", line 2157, in ray._raylet.execute_task_with_cancellation_handler
  File "/nix/store/cqr06x7l6j5cn6vafyfjv2dwvhdshg3j-python3.12-ray-2.46.0/lib/python3.12/site-packages/ray/_private/function_manager.py", line 361, in get_execution_info
    self._wait_for_function(function_descriptor, job_id)
  File "/nix/store/cqr06x7l6j5cn6vafyfjv2dwvhdshg3j-python3.12-ray-2.46.0/lib/python3.12/site-packages/ray/_private/function_manager.py", line 433, in _wait_for_function
    assert self._worker.actor_id in self._worker.actors
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError
An unexpected internal error occurred while the worker was executing a task.
=========== 346 passed, 22 warnings, 10 errors in 139.69s (0:02:19) ============</pre>

python313Packages.kserve
<pre>An unexpected internal error occurred while the worker was executing a task.
ERROR test/test_server.py::TestRayServer::test_infer - ray.exceptions.ActorDiedError: The actor died unexpectedly before finishing this task.
        class_name: ProxyActor
        actor_id: a3db96849fc7d7ae72227ddb01000000
        pid: 12599
        name: SERVE_PROXY_ACTOR-1d9d677c308522a4231ce606d4e2227b9672960ab4bb90d9c8a5e9e9
        namespace: serve
        ip: 127.0.0.1
The actor is dead because its worker process has died. Worker exit type: SYSTEM_ERROR Worker exit detail: Worker exits unexpectedly. Worker exits with an exit code None. Traceback (most recent call last):
  File "python/ray/_raylet.pyx", line 2300, in ray._raylet.task_execution_handler
  File "python/ray/_raylet.pyx", line 2157, in ray._raylet.execute_task_with_cancellation_handler
  File "/nix/store/mn9ff8sns4mljcwvk861yh30cyiajfn0-python3.13-ray-2.46.0/lib/python3.13/site-packages/ray/_private/function_manager.py", line 361, in get_execution_info
    self._wait_for_function(function_descriptor, job_id)
    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/mn9ff8sns4mljcwvk861yh30cyiajfn0-python3.13-ray-2.46.0/lib/python3.13/site-packages/ray/_private/function_manager.py", line 433, in _wait_for_function
    assert self._worker.actor_id in self._worker.actors
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError
An unexpected internal error occurred while the worker was executing a task.
=========== 346 passed, 22 warnings, 10 errors in 137.56s (0:02:17) ============</pre>
