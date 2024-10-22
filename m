From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.gymnasium: 0.29.1 -> 1.0.0
Date: Tue, 22 Oct 2024 16:41:07 +0000
Message-ID: <313379.rc1811063085@nixpkgs.nixlore.dev>
In-Reply-To: <313379.rc1811017241@nixpkgs.nixlore.dev>
References: <313379@nixpkgs.nixlore.dev> <313379.rc1811017241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313379#discussion_r1811063085
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gymnasium/default.nix b/pkgs/development/python-modules/gymnasium/default.nix
> @@ -69,20 +76,28 @@ buildPythonPackage rec {
> [...]
>      "tests/utils/test_save_video.py"
>      "tests/wrappers/test_record_video.py"
> -    "tests/wrappers/test_video_recorder.py"
>    ];
>  
> -  meta = with lib; {
> +  disabledTests = [
> +    "test_render_mode"

When not disabling this test, the behavior is the following:
It works for several environments but fails for `Reacher-v4`. Then `pytest` hangs forever:
```
tests/envs/test_rendering.py::test_render_modes[CartPole-v0] PASSED      [ 13%]
tests/envs/test_rendering.py::test_render_modes[CartPole-v1] PASSED      [ 13%]
tests/envs/test_rendering.py::test_render_modes[MountainCar-v0] PASSED   [ 13%]
tests/envs/test_rendering.py::test_render_modes[MountainCarContinuous-v0] PASSED [ 13%]
tests/envs/test_rendering.py::test_render_modes[Pendulum-v1] PASSED      [ 13%]
tests/envs/test_rendering.py::test_render_modes[Acrobot-v1] PASSED       [ 13%]
tests/envs/test_rendering.py::test_render_modes[phys2d/CartPole-v0] PASSED [ 13%]
tests/envs/test_rendering.py::test_render_modes[phys2d/CartPole-v1] PASSED [ 13%]
tests/envs/test_rendering.py::test_render_modes[phys2d/Pendulum-v0] PASSED [ 13%]
tests/envs/test_rendering.py::test_render_modes[LunarLander-v3] PASSED   [ 14%]
tests/envs/test_rendering.py::test_render_modes[LunarLanderContinuous-v3] PASSED [ 14%]
tests/envs/test_rendering.py::test_render_modes[BipedalWalker-v3] PASSED [ 14%]
tests/envs/test_rendering.py::test_render_modes[BipedalWalkerHardcore-v3] PASSED [ 14%]
tests/envs/test_rendering.py::test_render_modes[CarRacing-v3] PASSED     [ 14%]
tests/envs/test_rendering.py::test_render_modes[Blackjack-v1] PASSED     [ 14%]
tests/envs/test_rendering.py::test_render_modes[FrozenLake-v1] PASSED    [ 14%]
tests/envs/test_rendering.py::test_render_modes[FrozenLake8x8-v1] PASSED [ 14%]
tests/envs/test_rendering.py::test_render_modes[CliffWalking-v0] PASSED  [ 14%]
tests/envs/test_rendering.py::test_render_modes[Taxi-v3] PASSED          [ 14%]
tests/envs/test_rendering.py::test_render_modes[tabular/Blackjack-v0] PASSED [ 14%]
tests/envs/test_rendering.py::test_render_modes[tabular/CliffWalking-v0] PASSED [ 14%]
tests/envs/test_rendering.py::test_render_modes[Reacher-v4] FAILED       [ 14%]
```

By making it stop after the first failure (`-x` flag), we obtain:
```
        # Keep in Mujoco Context
>       self.con = mujoco.MjrContext(self.model, mujoco.mjtFontScale.mjFONTSCALE_150)
E       mujoco.FatalError: an OpenGL platform library has not been loaded into this process, this most likely means that a valid OpenGL context has not been created before mjr_makeContext was called

gymnasium/envs/mujoco/mujoco_rendering.py:67: FatalError
```
