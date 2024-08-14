From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: 0.6.1 -> 0.7.0
Date: Wed, 14 Aug 2024 14:39:40 +0000
Message-ID: <333589.c2288978438@nixpkgs.nixlore.dev>
In-Reply-To: <333589@nixpkgs.nixlore.dev>
References: <333589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333589#issuecomment-2288978438
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking the logs for the fails, they seem to mainly originate from the build failures of `castero` and `python311Packages.wandb` which both seem to be unrelated failures:

  `castero` build error
```
=================================== FAILURES ===================================
____________________________ test_menu_episode_item ____________________________

    def test_menu_episode_item():
        mymenu = EpisodeMenu(window, source)
        mymenu.update_items(feed)
>       assert mymenu.item == episode1
E       assert None == episode1
E        +  where None = <castero.menus.episodemenu.EpisodeMenu object at 0x7ffff3cfac60>.item

tests/test_menu_episode.py:56: AssertionError
__________________________ test_menu_episode_metadata __________________________

    def test_menu_episode_metadata():
        mymenu = EpisodeMenu(window, source)
        mymenu.update_items(feed)
>       assert mymenu.metadata == episode1.metadata
E       AssertionError: assert <MagicMock na...737283656112'> == <MagicMock na...737282166320'>
E         
E         Use -v to get more diff

tests/test_menu_episode.py:71: AssertionError
=============================== warnings summary ===============================
tests/conftest.py:60
  /build/source/tests/conftest.py:60: PytestDeprecationWarning: @pytest.yield_fixture is deprecated.
  Use @pytest.fixture instead; they are the same.
    @pytest.yield_fixture()

tests/conftest.py:95
  /build/source/tests/conftest.py:95: PytestDeprecationWarning: @pytest.yield_fixture is deprecated.
  Use @pytest.fixture instead; they are the same.
    @pytest.yield_fixture()

tests/conftest.py:102
  /build/source/tests/conftest.py:102: PytestDeprecationWarning: @pytest.yield_fixture is deprecated.
  Use @pytest.fixture instead; they are the same.
    @pytest.yield_fixture()

tests/test_display.py: 6 warnings
tests/test_downloadqueue.py: 1 warning
tests/test_perspective_chrono.py: 2 warnings
tests/test_perspective_downloaded.py: 3 warnings
tests/test_perspective_primary.py: 8 warnings
tests/test_perspective_queue.py: 14 warnings
tests/test_perspective_simple.py: 24 warnings
  /build/source/castero/downloadqueue.py:36: DeprecationWarning: getName() is deprecated, get the name attribute instead
    if thread.getName().startswith("download"):

tests/test_display.py::test_display_execute_command
  /nix/store/q5q9i0py1ffvqrw726b8dzd8myi6p986-python3.12-gevent-24.2.1/lib/python3.12/site-packages/gevent/os.py:426: DeprecationWarning: This process (pid=281) is multi-threaded, use of fork() may lead to deadlocks in the child.
    pid = fork()

tests/test_menu_episode.py::test_menu_episode_item
tests/test_menu_episode.py::test_menu_episode_metadata
tests/test_menu_episode.py::test_menu_episode_update_child
tests/test_menu_episode.py::test_menu_episode_invert
  /nix/store/fpyc2jjhp59fjd2vmks7kih8421zsmqc-python3.12-pytest-8.2.2/lib/python3.12/site-packages/_pytest/threadexception.py:77: PytestUnhandledThreadExceptionWarning: Exception in thread episodes_<MagicMock spec='Feed' id='140737299394688'>
  
  Traceback (most recent call last):
    File "/nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4/lib/python3.12/threading.py", line 1073, in _bootstrap_inner
      self.run()
    File "/nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4/lib/python3.12/threading.py", line 1010, in run
      self._target(*self._args, **self._kwargs)
    File "/build/source/castero/menus/episodemenu.py", line 100, in _request_source_episodes
      self.display()
    File "/build/source/castero/menu.py", line 169, in display
      items = self._items
              ^^^^^^^^^^^
    File "/build/source/castero/menus/episodemenu.py", line 35, in _items
      "attr": curses.color_pair(5) if episode.played else curses.A_NORMAL,
              ^^^^^^^^^^^^^^^^^^^^
  _curses.error: must call initscr() first
  
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_menu_episode.py::test_menu_episode_item - assert None == episode1
FAILED tests/test_menu_episode.py::test_menu_episode_metadata - AssertionError: assert <MagicMock na...737283656112'> == <MagicMock na...73...
========== 2 failed, 228 passed, 4 deselected, 66 warnings in 27.04s ===========
/nix/store/1r32fki5z5ivgaikgh8pq0r6vz3b0jpj-stdenv-linux/setup: line 1655: pop_var_context: head of shell_variables not a function context
```
  `python311Packages.wandb` build errors
```
lnfnr83qdiyshq-python3.11-pytest-8.2.2/lib/python3.11/site-packages/_pytest/config/__init__.py:1448: PytestConfigWarning: Unknown config option: timeout

    self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")

tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:57: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:57: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:74: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:74: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:158: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:158: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:265: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:265: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:286: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:286: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:308: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:308: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:330: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:330: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:351: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:351: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:372: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:372: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:394: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:394: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:428: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:428: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:459: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:459: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:490: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:490: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(90)

tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:491: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:491: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:530: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:530: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:556: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:556: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:594: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py:594: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_environment/test_aws.py:40: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_environment/test_aws.py:40: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_environment/test_aws.py:66: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_environment/test_aws.py:66: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_environment/test_aws.py:86: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_environment/test_aws.py:86: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_environment/test_aws.py:193: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_environment/test_aws.py:193: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_environment/test_aws.py:215: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_environment/test_aws.py:215: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_environment/test_azure.py:21: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_environment/test_azure.py:21: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_environment/test_azure.py:77: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_environment/test_azure.py:77: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_environment/test_gcp.py:14: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_environment/test_gcp.py:14: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_environment/test_gcp.py:26: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_environment/test_gcp.py:26: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_environment/test_gcp.py:45: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_environment/test_gcp.py:45: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_environment/test_gcp.py:73: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_environment/test_gcp.py:73: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_registry/test_acr.py:26: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_registry/test_acr.py:26: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_registry/test_acr.py:44: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_registry/test_acr.py:44: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_registry/test_ecr.py:15: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_registry/test_ecr.py:15: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_registry/test_ecr.py:34: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_registry/test_ecr.py:34: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_registry/test_ecr.py:55: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_launch/test_registry/test_ecr.py:55: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_lib/test_redir.py:183: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_lib/test_redir.py:183: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(5)

tests/pytest_tests/unit_tests/test_system_metrics/test_trainium.py:950: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_system_metrics/test_trainium.py:950: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(30)

tests/pytest_tests/unit_tests/test_system_metrics/test_trainium.py:961: 32 warnings
  /build/source/tests/pytest_tests/unit_tests/test_system_metrics/test_trainium.py:961: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(30)

tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:329: 32 warnings
  /build/source/tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:329: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:370: 32 warnings
  /build/source/tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:370: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:394: 32 warnings
  /build/source/tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:394: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:414: 32 warnings
  /build/source/tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:414: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:431: 32 warnings
  /build/source/tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:431: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:571: 32 warnings
  /build/source/tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:571: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:715: 32 warnings
  /build/source/tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:715: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(320)

tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:827: 32 warnings
  /build/source/tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:827: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(320)

tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:829: 32 warnings
  /build/source/tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:829: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:847: 32 warnings
  /build/source/tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:847: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(320)

tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:848: 32 warnings
  /build/source/tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:848: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:871: 32 warnings
  /build/source/tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:871: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(60)

tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:872: 32 warnings
  /build/source/tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:872: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:912: 32 warnings
  /build/source/tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:912: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:932: 32 warnings
  /build/source/tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:932: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:952: 32 warnings
  /build/source/tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:952: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:1150: 32 warnings
  /build/source/tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:1150: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:1197: 32 warnings
  /build/source/tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:1197: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:1219: 32 warnings
  /build/source/tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:1219: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:1273: 32 warnings
  /build/source/tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:1273: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:1287: 32 warnings
  /build/source/tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:1287: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:1302: 32 warnings
  /build/source/tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:1302: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:1320: 32 warnings
  /build/source/tests/pytest_tests/unit_tests_old/tests_launch/test_launch.py:1320: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.asyncio

tests/pytest_tests/unit_tests/test_launch/test_agent/test_agent.py: 19 warnings
tests/pytest_tests/unit_tests/test_launch/test_environment/test_azure.py: 2 warnings
tests/pytest_tests/unit_tests/test_launch/test_environment/test_gcp.py: 4 warnings
tests/pytest_tests/unit_tests/test_launch/test_environment/test_aws.py: 5 warnings
tests/pytest_tests/unit_tests/test_launch/test_registry/test_ecr.py: 3 warnings
tests/pytest_tests/unit_tests/test_launch/test_registry/test_acr.py: 2 warnings
  /nix/store/qjd6j70chzi0bxl226lnfnr83qdiyshq-python3.11-pytest-8.2.2/lib/python3.11/site-packages/_pytest/python.py:151: PytestUnhandledCoroutineWarning: async def functions are not natively supported and have been skipped.
  You need to install a suitable plugin for your async framework, for example:
    - anyio
    - pytest-asyncio
    - pytest-tornasync
    - pytest-trio
    - pytest-twisted
    warnings.warn(PytestUnhandledCoroutineWarning(msg.format(nodeid)))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/pytest_tests/unit_tests/test_lib/test_redir.py::test_print_torch_model[StreamWrapper] - assert 0.33396196365356445 < 0.2
= 1 failed, 883 passed, 50 skipped, 6 xfailed, 4 xpassed, 1989 warnings in 135.95s (0:02:15) =
/nix/store/1r32fki5z5ivgaikgh8pq0r6vz3b0jpj-stdenv-linux/setup: line 1655: pop_var_context: head of shell_variables not a function context
```
