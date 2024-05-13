From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gdal: 3.8.5 -> 3.9.0
Date: Mon, 13 May 2024 10:36:24 +0000
Message-ID: <311310.c2107227619@nixpkgs.nixlore.dev>
In-Reply-To: <311310@nixpkgs.nixlore.dev>
References: <311310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311310#issuecomment-2107227619
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`test_bag_write_values_at_nodata` test is failing

```
_____________ ERROR at teardown of test_bag_write_values_at_nodata _____________

    @pytest.fixture(autouse=True, scope="module")
    def check_no_file_leaks():
        num_files = len(gdaltest.get_opened_files())

        yield

        diff = len(gdaltest.get_opened_files()) - num_files
        if diff != 0 and "CI" in os.environ:
            print("Leak of file handles: %d leaked. Flaky on CI, so ignored" % diff)
        else:
>           assert diff == 0, "Leak of file handles: %d leaked" % diff
E           AssertionError: Leak of file handles: -1 leaked
E           assert -1 == 0
```
