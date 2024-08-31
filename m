From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad-unstable: b7b64d959f -> 59575c19d8
Date: Sat, 31 Aug 2024 23:10:59 +0000
Message-ID: <335314.rc1739932264@nixpkgs.nixlore.dev>
In-Reply-To: <335314.rc1724074518@nixpkgs.nixlore.dev>
References: <335314@nixpkgs.nixlore.dev> <335314.rc1724074518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335314#discussion_r1739932264
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -185,7 +189,8 @@ stdenv.mkDerivation rec {
>    HOME = "$TMP";
>  
>    # debug builds fail all but the python test
> -  doInstallCheck = !(debug);
> +  doCheck = (stable || testing);
> +  doInstallCheck = !debug && (stable || testing);

@jfly The problem is missing fontconfig file:
```
INFO     cli_util:utils.py:36 Executing command "kicad-cli sch export pdf --pages 1 -o /build/source/qa/tests/output/cli/basic_test.pone.pdf /build/source/qa/data/cli/basic_test/basic_test.kicad_sch"
_ test_sch_export_pythonbom[cli/basic_test/basic_test.kicad_sch-basic_test.pythonbom-6-cli_args0] _

kitest = <conftest.KiTestFixture object at 0x7fff6e6248c0>
test_file = 'cli/basic_test/basic_test.kicad_sch'
output_fn = 'basic_test.pythonbom', line_skip_count = 6, cli_args = []

    @pytest.mark.parametrize("test_file,output_fn,line_skip_count,cli_args",
                                [("cli/basic_test/basic_test.kicad_sch", "basic_test.pythonbom", 6, [])
                                 ])
    def test_sch_export_pythonbom( kitest,
                             test_file: str,
                             output_fn: str,
                             line_skip_count: int,
                             cli_args: List[str] ):
        input_file = kitest.get_data_file_path( test_file )
        compare_filepath = kitest.get_data_file_path( "cli/basic_test/{}".format( output_fn ) )
    
        output_filepath =  kitest.get_output_path( "cli/" ).joinpath( output_fn )
    
        command = ["kicad-cli", "sch", "export", "python-bom"]
        command.extend( cli_args )
        command.append( "-o" )
        command.append( str( output_filepath ) )
        command.append( input_file )
    
        stdout, stderr, exitcode = utils.run_and_capture( command )
    
        assert exitcode == 0
>       assert stderr == ''
E       AssertionError: assert 'Fontconfig e...ile: (null)\n' == ''
E         
E         + Fontconfig error: Cannot load default config file: No such file: (null)
```
Test passes in this environment
