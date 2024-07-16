From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mujoco: 3.1.6 -> 3.2.0
Date: Tue, 16 Jul 2024 05:40:49 +0000
Message-ID: <327508.c2230067678@nixpkgs.nixlore.dev>
In-Reply-To: <327508@nixpkgs.nixlore.dev>
References: <327508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327508#issuecomment-2230067678
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `dm-control` failure is a bit annoying...
```
copying dm_control/mujoco/testing/assets/frames/humanoid_seed_0_camera_0_240x320_software_reflection_False_shadow_False/frame_003.png -> build/lib/dm_control/mujoco/testing/assets/frames/humanoid_seed_0_camera_0_240x320_software_reflection_False_shadow_False
copying dm_control/locomotion/walkers/assets/build_fruitfly/assets/head_body.msh -> build/lib/dm_control/locomotion/walkers/assets/build_fruitfly/assets
copying dm_control/mujoco/testing/assets/frames/cartpole_seed_0_camera_0_320x240_software/frame_000.png -> build/lib/dm_control/mujoco/testing/assets/frames/cartpole_seed_0_camera_0_320x240_software
copying dm_control/locomotion/walkers/assets/build_fruitfly/assets/abdomen_5_lower.msh -> build/lib/dm_control/locomotion/walkers/assets/build_fruitfly/assets
copying dm_control/locomotion/walkers/assets/build_fruitfly/assets/abdomen_6_lower.msh -> build/lib/dm_control/locomotion/walkers/assets/build_fruitfly/assets
copying dm_control/mujoco/testing/assets/frames/humanoid_seed_0_camera_head_track_64x64_software/frame_006.png -> build/lib/dm_control/mujoco/testing/assets/frames/humanoid_seed_0_camera_head_track_64x64_software
copying dm_control/locomotion/soccer/assets/pitch/pitch_nologo_m.png -> build/lib/dm_control/locomotion/soccer/assets/pitch
copying dm_control/suite/swimmer.xml -> build/lib/dm_control/suite
copying dm_control/suite/dog_assets/BONEPhalanxpmxinutlis_digiti_V_L.stl -> build/lib/dm_control/suite/dog_assets
copying dm_control/mujoco/testing/assets/frames/humanoid_seed_0_camera_0_240x320_hardware_reflection_False_shadow_False/frame_012.png -> build/lib/dm_control/mujoco/testing/assets/frames/humanoid_seed_0_camera_0_240x320_hardware_reflection_False_shadow_False
copying dm_control/suite/dog_assets/BONEMetatarsi_L_3.stl -> build/lib/dm_control/suite/dog_assets
copying dm_control/locomotion/walkers/assets/build_fruitfly/assets/tarsus_T2_1_left_body.msh -> build/lib/dm_control/locomotion/walkers/assets/build_fruitfly/assets
copying dm_control/locomotion/walkers/assets/fruitfly_v2/thorax_body.msh -> build/lib/dm_control/locomotion/walkers/assets/fruitfly_v2
installing to build/bdist.linux-x86_64/wheel
running install
running build_mjbindings
Traceback (most recent call last):
  File "/build/source/dm_control/autowrap/autowrap.py", line 126, in <module>
    app.run(main)
  File "/nix/store/jlild7gl1fj4gwjim35cbavzd1r6y733-python3.11-absl-py-2.1.0/lib/python3.11/site-packages/absl/app.py", line 308, in run
    _run_main(main, args)
  File "/nix/store/jlild7gl1fj4gwjim35cbavzd1r6y733-python3.11-absl-py-2.1.0/lib/python3.11/site-packages/absl/app.py", line 254, in _run_main
    sys.exit(main(argv))
             ^^^^^^^^^^
  File "/build/source/dm_control/autowrap/autowrap.py", line 109, in main
    parser.parse_consts_typedefs(src)
  File "/build/source/dm_control/autowrap/binding_generator.py", line 199, in parse_consts_typedefs
    self.recurse_into_conditionals(tokens)
  File "/build/source/dm_control/autowrap/binding_generator.py", line 214, in recurse_into_conditionals
    self.typedefs_dict.update({token.name: token.typename})
  File "/build/source/dm_control/autowrap/codegen_util.py", line 76, in __setitem__
    raise ValueError("Key '{}' already exists.".format(k))
ValueError: Key 'mjtNum' already exists.
Traceback (most recent call last):
  File "/nix/store/jlvhdbpb49zvgyskmfsniscvhwm5r27l-python3.11-pyproject-hooks-1.0.0/lib/python3.11/site-packages/pyproject_hooks/_in_process/_in_process.py", line 353, in <module>
    main()
  File "/nix/store/jlvhdbpb49zvgyskmfsniscvhwm5r27l-python3.11-pyproject-hooks-1.0.0/lib/python3.11/site-packages/pyproject_hooks/_in_process/_in_process.py", line 335, in main
    json_out['return_val'] = hook(**hook_input['kwargs'])
                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/jlvhdbpb49zvgyskmfsniscvhwm5r27l-python3.11-pyproject-hooks-1.0.0/lib/python3.11/site-packages/pyproject_hooks/_in_process/_in_process.py", line 251, in build_wheel
    return _build_backend().build_wheel(wheel_directory, config_settings,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/niacps3c0qx734l2sw9fgxl5gjm365xs-python3.11-setuptools-70.0.0/lib/python3.11/site-packages/setuptools/build_meta.py", line 410, in build_wheel
    return self._build_with_temp_dir(
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/niacps3c0qx734l2sw9fgxl5gjm365xs-python3.11-setuptools-70.0.0/lib/python3.11/site-packages/setuptools/build_meta.py", line 395, in _build_with_temp_dir
    self.run_setup()
  File "/nix/store/niacps3c0qx734l2sw9fgxl5gjm365xs-python3.11-setuptools-70.0.0/lib/python3.11/site-packages/setuptools/build_meta.py", line 311, in run_setup
    exec(code, locals())
  File "<string>", line 174, in <module>
  File "/nix/store/niacps3c0qx734l2sw9fgxl5gjm365xs-python3.11-setuptools-70.0.0/lib/python3.11/site-packages/setuptools/__init__.py", line 103, in setup
    return distutils.core.setup(**attrs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/niacps3c0qx734l2sw9fgxl5gjm365xs-python3.11-setuptools-70.0.0/lib/python3.11/site-packages/setuptools/_distutils/core.py", line 184, in setup
    return run_commands(dist)
           ^^^^^^^^^^^^^^^^^^
  File "/nix/store/niacps3c0qx734l2sw9fgxl5gjm365xs-python3.11-setuptools-70.0.0/lib/python3.11/site-packages/setuptools/_distutils/core.py", line 200, in run_commands
    dist.run_commands()
  File "/nix/store/niacps3c0qx734l2sw9fgxl5gjm365xs-python3.11-setuptools-70.0.0/lib/python3.11/site-packages/setuptools/_distutils/dist.py", line 969, in run_commands
    self.run_command(cmd)
  File "/nix/store/niacps3c0qx734l2sw9fgxl5gjm365xs-python3.11-setuptools-70.0.0/lib/python3.11/site-packages/setuptools/dist.py", line 968, in run_command
    super().run_command(command)
  File "/nix/store/niacps3c0qx734l2sw9fgxl5gjm365xs-python3.11-setuptools-70.0.0/lib/python3.11/site-packages/setuptools/_distutils/dist.py", line 988, in run_command
    cmd_obj.run()
  File "/nix/store/fzkd24hniy42q42ilw6ilnc5vw5q0m7x-python3.11-wheel-0.43.0/lib/python3.11/site-packages/wheel/bdist_wheel.py", line 403, in run
    self.run_command("install")
  File "/nix/store/niacps3c0qx734l2sw9fgxl5gjm365xs-python3.11-setuptools-70.0.0/lib/python3.11/site-packages/setuptools/_distutils/cmd.py", line 316, in run_command
    self.distribution.run_command(command)
  File "/nix/store/niacps3c0qx734l2sw9fgxl5gjm365xs-python3.11-setuptools-70.0.0/lib/python3.11/site-packages/setuptools/dist.py", line 968, in run_command
    super().run_command(command)
  File "/nix/store/niacps3c0qx734l2sw9fgxl5gjm365xs-python3.11-setuptools-70.0.0/lib/python3.11/site-packages/setuptools/_distutils/dist.py", line 988, in run_command
    cmd_obj.run()
  File "<string>", line 138, in run
  File "/nix/store/niacps3c0qx734l2sw9fgxl5gjm365xs-python3.11-setuptools-70.0.0/lib/python3.11/site-packages/setuptools/_distutils/cmd.py", line 316, in run_command
    self.distribution.run_command(command)
  File "/nix/store/niacps3c0qx734l2sw9fgxl5gjm365xs-python3.11-setuptools-70.0.0/lib/python3.11/site-packages/setuptools/dist.py", line 968, in run_command
    super().run_command(command)
  File "/nix/store/niacps3c0qx734l2sw9fgxl5gjm365xs-python3.11-setuptools-70.0.0/lib/python3.11/site-packages/setuptools/_distutils/dist.py", line 988, in run_command
    cmd_obj.run()
  File "<string>", line 113, in run
  File "/nix/store/hyppxdhgqx7nbg394j97yhmi6vizl074-python3-3.11.9/lib/python3.11/subprocess.py", line 413, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['/nix/store/hyppxdhgqx7nbg394j97yhmi6vizl074-python3-3.11.9/bin/python3.11', 'dm_control/autowrap/autowrap.py', '--header_paths=/nix/store/653d3mvnb31cn6vf2m44bfjya7wkvb3q-python3.11-mujoco-3.2.0/lib/python3.11/site-packages/mujoco/include/mujoco/mjdata.h /nix/store/653d3mvnb31cn6vf2m44bfjya7wkvb3q-python3.11-mujoco-3.2.0/lib/python3.11/site-packages/mujoco/include/mujoco/mjmodel.h /nix/store/653d3mvnb31cn6vf2m44bfjya7wkvb3q-python3.11-mujoco-3.2.0/lib/python3.11/site-packages/mujoco/include/mujoco/mjrender.h /nix/store/653d3mvnb31cn6vf2m44bfjya7wkvb3q-python3.11-mujoco-3.2.0/lib/python3.11/site-packages/mujoco/include/mujoco/mjtnum.h /nix/store/653d3mvnb31cn6vf2m44bfjya7wkvb3q-python3.11-mujoco-3.2.0/lib/python3.11/site-packages/mujoco/include/mujoco/mjui.h /nix/store/653d3mvnb31cn6vf2m44bfjya7wkvb3q-python3.11-mujoco-3.2.0/lib/python3.11/site-packages/mujoco/include/mujoco/mjvisualize.h /nix/store/653d3mvnb31cn6vf2m44bfjya7wkvb3q-python3.11-mujoco-3.2.0/lib/python3.11/site-packages/mujoco/include/mujoco/mjxmacro.h /nix/store/653d3mvnb31cn6vf2m44bfjya7wkvb3q-python3.11-mujoco-3.2.0/lib/python3.11/site-packages/mujoco/include/mujoco/mujoco.h', '--output_dir=/build/source/build/lib/dm_control/mujoco/wrapper/mjbindings']' returned non-zero exit status 1.
```
