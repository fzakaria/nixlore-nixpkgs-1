From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.mlflow: 2.14.3 -> 2.16.2
Date: Mon, 07 Oct 2024 16:02:08 +0000
Message-ID: <347104.c2397327030@nixpkgs.nixlore.dev>
In-Reply-To: <347104@nixpkgs.nixlore.dev>
References: <347104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347104#issuecomment-2397327030
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea why, but this update seems to break a single test of `wandb`:
```
=================================== FAILURES ===================================
__________________________________ test_dcgm ___________________________________
[gw6] linux -- Python 3.11.9 /nix/store/zy22nlap6gznpjhqry4w0hgw5mf62q3f-python3-3.11.9/bin/python3.11

test_settings = <function test_settings.<locals>.update_test_settings at 0x7ffe829840e0>

    def test_dcgm(test_settings):
        with mock.patch.object(
            wandb.sdk.internal.system.assets.open_metrics.requests.Session,
            "get",
            mocked_requests_get,
        ):
            interface = AssetInterface()
            settings = SettingsStatic(
                test_settings(
                    dict(
                        _stats_sample_rate_seconds=1,
                        _stats_samples_to_average=1,
                    )
                ).to_proto()
            )
            shutdown_event = threading.Event()

            url = "http://localhost:9400/metrics"

            dcgm = OpenMetrics(
                interface=interface,
                settings=settings,
                shutdown_event=shutdown_event,
                name="dcgm",
                url=url,
            )

>           assert dcgm.is_available(url)
E           AssertionError: assert False
E            +  where False = is_available('http://localhost:9400/metrics')
E            +    where is_available = <wandb.sdk.internal.system.assets.open_metrics.OpenMetrics object at 0x7ffe8299a810>.is_available

/build/source/tests/pytest_tests/unit_tests/test_system_metrics/test_open_metrics.py:147: AssertionError
```
